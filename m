From: "kilyanni" <kilyanni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ivpn-service: fix quantum encryption
Date: Sat, 23 May 2026 21:59:28 +0000
Message-ID: <523464.rc3293537298@nixpkgs.nixlore.dev>
In-Reply-To: <523464.patch.8b738b500c51@nixpkgs.nixlore.dev>
References: <523464@nixpkgs.nixlore.dev> <523464.patch.8b738b500c51@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523464#discussion_r3293537298
X-GitHub-Login: kilyanni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/iv/ivpn-service/package.nix b/pkgs/by-name/iv/ivpn-service/package.nix

```suggestion
  postBuild = ''
    $CC -Wall -O2 -pthread \
        References/common/kem-helper/main.c \
        References/common/kem-helper/base64.c \
        -loqs -Wl,-z,stack-size=5242880 \
        -o kem-helper
  '';

  postInstall = ''
    mv $out/bin/{daemon,ivpn-service}
    install -Dm755 kem-helper $out/kem/kem-helper
  '';
```

IMO the build should be kept in the build phase

The linking flags are not needed due to the nix cc-wrapper pulling in the libraries from `buildInputs` automatically

(Also `$CC` instead of `gcc` should theoretically allow `pkgsClang.ivpn` to work as intended)
