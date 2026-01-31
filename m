From: "gepbird" <gepbird@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] earlyoom: 1.8.2 -> 1.9.0
Date: Sat, 31 Jan 2026 12:56:02 +0000
Message-ID: <483412.rc2749539429@nixpkgs.nixlore.dev>
In-Reply-To: <483412.rc2747299770@nixpkgs.nixlore.dev>
References: <483412@nixpkgs.nixlore.dev> <483412.rc2747299770@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/483412#discussion_r2749539429
X-GitHub-Login: gepbird
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ea/earlyoom/package.nix b/pkgs/by-name/ea/earlyoom/package.nix
> @@ -13,33 +12,28 @@
> [...]
> -    hash = "sha256-HZ7llMNdx2u1a6loIFjXt5QNkYpJp8GqLKxDf9exuzE=";
> +    hash = "sha256-eNWg96+uQn/s+iBCm8TH26pXVVzBdqbeQxVP2t4W7YA=";
>    };
>  
>    outputs = [ "out" ] ++ lib.optionals withManpage [ "man" ];
>  
> -  patches = [
> -    ./0000-fix-dbus-path.patch

> The patch changed the path for dbus to /usr/bin. In the commit I linked, on line 123 there is this:
> 
> ```c
>     const char* dbus_send_path = "/usr/bin/dbus-send";
> ```

I see that, but we still don't want `/usr/bin/` paths in Nix, which is why our patch was added.

They removed the dbus-send line here (line 69):
https://github.com/rfjakob/earlyoom/commit/4fb4ab89a495427305c82983d168a0efb3482921#diff-0bc65e62b22f542a4d4a54ff38bc3238ec54565b476faceec08b5db98e8cc590L69
```diff
-    const char* dbus_send_path = "/usr/bin/dbus-send";
```

But added it back on line 123 that you mentioned:
https://github.com/rfjakob/earlyoom/commit/4fb4ab89a495427305c82983d168a0efb3482921#diff-0bc65e62b22f542a4d4a54ff38bc3238ec54565b476faceec08b5db98e8cc590R123
```diff
+    const char* dbus_send_path = "/usr/bin/dbus-send";
```

Unless I'm misunderstanding the bigger picture, without this patch a call to `/usr/bin/dbus-send` could fail with no such file or directory error.
I suggest updating the `0000-fix-dbus-path.patch` instead:
```diff
@@ -175,7 +175,7 @@ static void notify_dbus(const char* body)
         body2,
         NULL
     };
-    const char* dbus_send_path = "/usr/bin/dbus-send";
+    const char* dbus_send_path = "dbus-send";
     notify_spawn_subprocess(dbus_send_path, argv, NULL, 0);
 }
 
```

I'm not sure about why does `dbus-send` exist 2 times now (the other in `argv`) and 2 times previously. I'm also not sure if it tries to look look up this `/usr/bin/dbus-send` file. If you can give an example of it using dbus-send correctly that proves this patch is unnecessary, I'm more than happy to remove it. But without properly understanding it's effect, let's not risk potentially hard to spot or hard to debug regressions.
