From: "ikcii" <ikcii@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] audiosource: init at 1.4
Date: Wed, 14 Jan 2026 18:37:59 +0000
Message-ID: <473776.rc2691602066@nixpkgs.nixlore.dev>
In-Reply-To: <473776.rc2691502552@nixpkgs.nixlore.dev>
References: <473776@nixpkgs.nixlore.dev> <473776.rc2691502552@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/473776#discussion_r2691602066
X-GitHub-Login: ikcii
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

> What is the purpose of this patch? Do the flags for `adb` not work otherwise?

Yeah apparently for more recent versions of Android it won't work or something like that, I'll most likely suggest the fix upstream soon

Edit: To elaborate a bit - yes it does 100% crash without this fix, from what I understand the reason is how new Android versions work with ADB or how ADB works with new Android versions or similar, without that fix it'd error out (Android 16, not many phones have it yet so I can see how it wasn't fixed yet) when used with my phone and this fix I've found online fixed the problem
