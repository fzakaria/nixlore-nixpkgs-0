From: "ChaosTheChaotic" <ChaosTheChaotic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: equibop (aarch64-linux)
Date: Wed, 28 Jan 2026 21:57:10 +0000
Message-ID: <452500.c3814139438@nixpkgs.nixlore.dev>
In-Reply-To: <452500@nixpkgs.nixlore.dev>
References: <452500@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/452500#issuecomment-3814139438
X-GitHub-Login: ChaosTheChaotic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On the latest update to equibop to 3.1.7 (at this point in time), aarch64-linux still breaks due to how the build script handles node_modules and the fact that it does not seem to account for aarch64 with esbuild. However I was able to come up with a messy but working fix.
```
(equibop.overrideAttrs (oldAttrs: {
  ESBUILD_BINARY_PATH = "${pkgs.esbuild}/bin/esbuild";
  
  preBuild = (oldAttrs.preBuild or "") + ''
    chmod -R u+w node_modules/esbuild

    find node_modules/esbuild -name "*.js" -exec sed -i 's/"0.27.2"/"${pkgs.esbuild.version}"/g' {} +
  '';

  postFixup = (oldAttrs.postFixup or "") + ''
    wrapProgram $out/bin/equibop --add-flags "--user-agent-os windows"
  '';
}))
```
The find and sed patch is needed since the pkgs.esbuild version is lower than the needed version for building causing the build to error and stop anyways, so the check is removed to just have it work. This works on my machine however I have no other aarch64 machines to test this on.
