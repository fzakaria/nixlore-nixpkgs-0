From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] victorialogs: 1.36.1 -> 1.38.0
Date: Sun, 23 Nov 2025 08:13:07 +0000
Message-ID: <457078.rc2553862247@nixpkgs.nixlore.dev>
In-Reply-To: <457078.rc2553618277@nixpkgs.nixlore.dev>
References: <457078@nixpkgs.nixlore.dev> <457078.rc2553618277@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/457078#discussion_r2553862247
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/vi/victorialogs/package.nix b/pkgs/by-name/vi/victorialogs/package.nix
> @@ -34,11 +34,9 @@ buildGoModule (finalAttrs: {
>  
>    postPatch = ''
>      # Allow older go versions
> -    substituteInPlace go.mod \
> -      --replace-fail "go 1.25.2" "go ${finalAttrs.passthru.go.version}"
> +    sed -i go.mod -e 's/^go .*/go ${finalAttrs.passthru.go.version}/'

~As I was just copying what was done in the victoriametrics package (like statet in the PR description) to keep both in logic kinda the same and I am not very into sed magic I have doubts being able to produce the request (tho it sounds reasonable in overall to me) I will just drop that commit for now (later when I am at my desktop).~

~Tho I think that the concern is already an issue with the old code, the sed is just more flexible in replacing the source version. So IMHO it will stay the same issue, even after dropping the commit.~
