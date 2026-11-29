From: "ipoupaille" <ipoupaille@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: squeekboard: build failure
Date: Sun, 29 Nov 2026 13:35:07 +0000
Message-ID: <594987.c7256648769@nixpkgs.nixlore.dev>
In-Reply-To: <594987@nixpkgs.nixlore.dev>
References: <594987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/594987#issuecomment-7256648769
X-GitHub-Login: ipoupaille
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Peut-être que ce patch serait mieux :
```patch
---
diff --git a/src/vkeyboard.rs b/src/vkeyboard.rs
index 886ce949..7723a7e1 100644
--- a/src/vkeyboard.rs
+++ b/src/vkeyboard.rs
@@ -39,14 +39,14 @@ pub mod c {
     impl Drop for KeyMap {
         fn drop(&mut self) {
             unsafe {
-                close(self.fd as u32);
+                let _ = close(self.fd as i32);
             }
         }
     }
 
     extern "C" {
         // From libc, to let KeyMap get deallocated.
-        fn close(fd: u32);
+        fn close(fd: i32) -> i32;
 
         pub fn eek_virtual_keyboard_v1_key(
             virtual_keyboard: ZwpVirtualKeyboardV1,
```
