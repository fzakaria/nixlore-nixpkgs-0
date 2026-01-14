From: "bengsparks" <bengsparks@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiosource: init at 1.4
Date: Wed, 14 Jan 2026 18:05:34 +0000
Message-ID: <473776.rc2691502552@nixpkgs.nixlore.dev>
In-Reply-To: <473776.patch.101cace000e1@nixpkgs.nixlore.dev>
References: <473776@nixpkgs.nixlore.dev> <473776.patch.101cace000e1@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473776#discussion_r2691502552
X-GitHub-Login: bengsparks
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/au/audiosource/unused-logic-removal-and-args-fix.patch b/pkgs/by-name/au/audiosource/unused-logic-removal-and-args-fix.patch
> @@ -0,0 +1,82 @@
> [...]
> +
> + PYSOCAT="$(cat <<EOF
> +@@ -81,22 +73,12 @@ install() {
> +
> + 	echo '[+] Installing Audio Source'
> +
> +-	adb install -rtg "$AUDIOSOURCE_APK" || {
> ++	adb install -r -t -g "$AUDIOSOURCE_APK" || {

What is the purpose of this patch? Do the flags for `adb` not work otherwise?
