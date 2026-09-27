From: "kachick" <kachick@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pinact: 4.1.1 -> 5.0.0
Date: Sun, 27 Sep 2026 05:17:55 +0000
Message-ID: <567248.rc4114192149@nixpkgs.nixlore.dev>
In-Reply-To: <567248.patch.32152f7bdce8@nixpkgs.nixlore.dev>
References: <567248@nixpkgs.nixlore.dev> <567248.patch.32152f7bdce8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/567248#discussion_r4114192149
X-GitHub-Login: kachick
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/pi/pinact/package.nix b/pkgs/by-name/pi/pinact/package.nix
> @@ -11,18 +11,19 @@
>  let
>    mainProgram = "pinact";
>  in
> -buildGoModule (finalAttrs: {
> +buildGo127Module (finalAttrs: {

**note**:

Ideally pinning the Go version requires the comment as documented in.
https://github.com/NixOS/nixpkgs/blob/af0a030d8c47ec915d485102a5b7665f24180956/pkgs/build-support/go/README.md?plain=1#L32-L34
ref: https://github.com/NixOS/nixpkgs/commit/3ab4d2791dc01a9439cb89e264b2775b84537ab5
But many packages seems not following this guide yet, I also missed this point in my PRs.

If I may add the comment.

```suggestion
# go.mod for this package regularly requires a newer version than buildGoModule uses. See https://github.com/NixOS/nixpkgs/pull/472064 for detail
buildGo127Module (finalAttrs: {
```
