From: "M0streng0" <M0streng0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ostui: init at 1.0.4
Date: Mon, 08 Sep 2025 17:44:47 +0000
Message-ID: <440684.c3267299286@nixpkgs.nixlore.dev>
In-Reply-To: <440684@nixpkgs.nixlore.dev>
References: <440684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440684#issuecomment-3267299286
X-GitHub-Login: M0streng0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Some new updates from upstream (https://todo.sr.ht/~ser/ostui/3#event-426742)... The developer acknowledges that this is definitely an issue, but finds it weird that their build process works fine.

They use cross-compilation from ArchLinux for their build process, so type checking issues such as the mismatch between `float64` and `int` might not be caught during cross-compilation.

I don't have the means to test whether casting the `positionSeconds` to an `int` would solve the issue, so I'd like to ask someone to please test the following patch and inform whether the package builds successfully on Darwin.

If the patch works, I'll inform the developer, and they've already mentioned they're willing to modify the source code promptly.

**Proposed patch:**

```dif
diff --git a/remote/mpmedia_mac.go b/remote/mpmedia_mac.go
index 647eb21..81d8953 100644
--- a/remote/mpmedia_mac.go
+++ b/remote/mpmedia_mac.go
@@ -195,7 +195,7 @@ func (mp *MPMediaHandler) OnCommandSeek(positionSeconds float64) {
        if mp == nil || mp.player == nil {
                return
        }
-       if err := mp.player.SeekAbsolute(positionSeconds); err != nil {
+       if err := mp.player.SeekAbsolute(int(positionSeconds)); err != nil {
                mp.logger.PrintError("SeekAbsolute", err)
        }
 }
```
