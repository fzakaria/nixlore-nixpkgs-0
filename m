From: "sudoer777" <sudoer777@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: opencode: killed due to invalid signature (aarch64-darwin, macOS 27 Beta 4)
Date: Mon, 10 Aug 2026 05:40:33 +0000
Message-ID: <550300.c5236334220@nixpkgs.nixlore.dev>
In-Reply-To: <550300@nixpkgs.nixlore.dev>
References: <550300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/550300#issuecomment-5236334220
X-GitHub-Login: sudoer777
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also tried moving the signing to `postBuild` like so, and it still failed:
```nix
{
  postInstall = lib.optionalString (stdenv.buildPlatform.canExecute stdenv.hostPlatform) ''
      installShellCompletion --cmd opencode \
        --bash <($out/bin/opencode completion) \
        --zsh <(SHELL=/bin/zsh $out/bin/opencode completion)
    '';

  postBuild = lib.optionalString stdenv.hostPlatform.isDarwin ''
    codesign --force --sign - $out/bin/opencode
  '';
}
```
I don't see any indication of it exiting the build stage before running whatever the "smoke test" is.

EDIT: It looks like it fails here, so maybe it's an upstream issue?: https://github.com/anomalyco/opencode/blob/0bff28de09105088ff5bdefab91413d55c28dff1/packages/opencode/script/build.ts#L207
