From: "pbsds" <pbsds@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] starfox64recomp: fix building with gcc16
Date: Thu, 15 Oct 2026 18:07:01 +0000
Message-ID: <553200.rc4286574040@nixpkgs.nixlore.dev>
In-Reply-To: <553200.patch.9b245a617789@nixpkgs.nixlore.dev>
References: <553200@nixpkgs.nixlore.dev> <553200.patch.9b245a617789@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/553200#discussion_r4286574040
X-GitHub-Login: pbsds
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/st/starfox64recomp/package.nix b/pkgs/by-name/st/starfox64recomp/package.nix
> @@ -42,31 +44,95 @@ let
> [...]
> +  src = fetchFromGitLab {
>      owner = "sonicdcer";
>      repo = "Starfox64Recomp";
> -    tag = finalAttrs.version;
> -    hash = "sha256-JhrVF7YjDrZcmL+7S8g/g5SQ3WcxnM9LJryT0Ss3uMw=";
> -    fetchSubmodules = true;
> +    tag = "v${finalAttrs.version}";
> +    hash = "sha256-fOc64p5WZ98rxW/KWk1dYs3aqRxqBkFP66m7z07P3oQ=";

```suggestion
    hash = "sha256-fOc64p5WZ98rxW/KWk1dYs3aqRxqBkFP66m7z07P3oQ=";
    fetchSubmodules = false; # FIXME: submodules reference removed repositories.
```
