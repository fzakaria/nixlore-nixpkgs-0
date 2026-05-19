From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_cvc5:_1.3.3_=E2=86=92_1.3.4?=
Date: Tue, 19 May 2026 12:42:18 +0000
Message-ID: <521819.rc3266333922@nixpkgs.nixlore.dev>
In-Reply-To: <521819.patch.27487253285b@nixpkgs.nixlore.dev>
References: <521819@nixpkgs.nixlore.dev> <521819.patch.27487253285b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521819#discussion_r3266333922
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/sy/symfpu/package.nix b/pkgs/by-name/sy/symfpu/package.nix
> @@ -8,13 +8,18 @@
> [...]
> +  version = "1.2.0-unstable-2026-05-13";
>  
>    src = fetchFromGitHub {
>      owner = "martin-cs";
>      repo = "symfpu";
> -    rev = "8fbe139bf0071cbe0758d2f6690a546c69ff0053";
> -    sha256 = "1jf5lkn67q136ppfacw3lsry369v7mdr1rhidzjpbz18jfy9zl9q";
> +    rev = "40bdec00e99f8ea1b96c3dac0a05eed11c541639";

```suggestion
    rev = {
      "1.2.0-unstable-2026-05-13" = "40bdec00e99f8ea1b96c3dac0a05eed11c541639";
      "0-unstable-2019-05-17" = "8fbe139bf0071cbe0758d2f6690a546c69ff0053";
    };
```
Just realised, without this we are relying on the NixOS cache to have the old version, and when it doesn't, I don't think it will be able to get the source.
