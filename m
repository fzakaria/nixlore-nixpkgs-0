From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-workspace: apply patch to fix crash with media applet
Date: Fri, 26 Sep 2025 22:32:36 +0000
Message-ID: <446469.rc2383609481@nixpkgs.nixlore.dev>
In-Reply-To: <446469.patch.013d6e6f8527@nixpkgs.nixlore.dev>
References: <446469@nixpkgs.nixlore.dev> <446469.patch.013d6e6f8527@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/446469#discussion_r2383609481
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/kde/plasma/plasma-workspace/default.nix b/pkgs/kde/plasma/plasma-workspace/default.nix
> @@ -33,6 +34,12 @@ mkKdeDerivation {
>        # @QtBinariesDir@ only appears in the *removed* lines of the diff
>        QtBinariesDir = null;
>      })
> +    # Fixes https://github.com/NixOS/nixpkgs/issues/442630, next upstream release should already contain this patch
> +    (fetchpatch2 {

```
┃ error: hash mismatch in fixed-output derivation '/nix/store/igcr4zcsn2q2fgnnrn5v3p0inb2rn27g-fix-media-appl…
┃            likely URL: https://invent.kde.org/plasma/plasma-workspace/-/commit/30273fb2afcc6e304951c8895bb1…
┃             specified: sha256-1p1CjxRioCDm5ugoI8l6kDlOse5FbDJ71tTAY9LPvRc=
┃                   got: sha256-OCrrHblnkL4n2uIQMz+LMbbCdNqlvpLzjguLKhzntQM=
```

Can you swap this to fetchpatch and invalidate the hash? The hash here is already wrong + fetchpatch2 hashes can be unstable because commit prefix lengths in patches can change.

https://github.com/nixos/nixpkgs/blob/master/pkgs/README.md#fetching-patches

Maybe fetchpatch2 is fine it looks like the patch has full commit shas:

```
diff --git a/applets/mediacontroller/AlbumArtStackView.qml b/applets/mediacontroller/AlbumArtStackView.qml
index 08159215cde366beadc335bca5b9db3e1ee320f6..69dbd5a101c39dd4874bb2148f79e25386d18405 100644
--- a/applets/mediacontroller/AlbumArtStackView.qml
+++ b/applets/mediacontroller/AlbumArtStackView.qml
@@ -58,6 +58,16 @@ Item {
```

Not sure how your hash ended up out of date though.
