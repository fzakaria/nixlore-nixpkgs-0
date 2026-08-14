From: "lionello" <lionello@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ldc: 1.41.0 -> 1.42.0
Date: Fri, 14 Aug 2026 21:04:26 +0000
Message-ID: <546711.rc3787151078@nixpkgs.nixlore.dev>
In-Reply-To: <546711.patch.d75de015adf0@nixpkgs.nixlore.dev>
References: <546711@nixpkgs.nixlore.dev> <546711.patch.d75de015adf0@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/546711#discussion_r3787151078
X-GitHub-Login: lionello
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/tu/tumiki-fighters/ldc-1.42.0-dangling-else.patch b/pkgs/by-name/tu/tumiki-fighters/ldc-1.42.0-dangling-else.patch
> @@ -0,0 +1,23 @@
> [...]
> +-	mp = 5;
> +-      else
> +-	sen = SoundManager.Se.STUCK_BONUS_PUSHIN;
> ++    if (manager.mode == GameManager.Mode.EXTRA) {
> ++      if (stuckEnemies.pullInRatio >= 1) {
> ++        mp = 5;
> ++      } else {
> ++    	sen = SoundManager.Se.STUCK_BONUS_PUSHIN;

```suggestion
+	mp = 5;
+      } else {
+	sen = SoundManager.Se.STUCK_BONUS_PUSHIN;
```
