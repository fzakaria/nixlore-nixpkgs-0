From: "Lippiece" <Lippiece@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] throne: 1.0.13 -> 1.1.2
Date: Tue, 26 May 2026 18:16:43 +0000
Message-ID: <489883.c4547290362@nixpkgs.nixlore.dev>
In-Reply-To: <489883@nixpkgs.nixlore.dev>
References: <489883@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/489883#issuecomment-4547290362
X-GitHub-Login: Lippiece
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No issues, TUN mode works. 

However, I need 1.1.3 for `naive` support. I tried patching `parentcheck.CheckParentProcess()` out, it still crashes with the message from that function that wasn't supposed to be called now.

Silly me, I was adding the patch to `Throne`, not `ThroneCore`!

All you have to do is:
```patch
diff --git a/main.go b/main.go
index 37b69be..2d458f3 100644
--- a/main.go
+++ b/main.go
@@ -27,8 +27,6 @@
 	}
 	debug = os.Getenv("THRONE_CORE_DEBUG") == "1"

-	parentcheck.CheckParentProcess()
-
 	// Exit when parent dies
 	go func() {
 		parent, err := os.FindProcess(parentcheck.ParentPID)
```

Now there's `cronet: library not found`, however...
