From: "liberodark" <liberodark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] uutils-coreutils: 0.1.0 -> 0.2.0
Date: Sat, 06 Sep 2025 15:06:35 +0000
Message-ID: <440679.c3262367037@nixpkgs.nixlore.dev>
In-Reply-To: <440679@nixpkgs.nixlore.dev>
References: <440679@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/440679#issuecomment-3262367037
X-GitHub-Login: liberodark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

Have fix build : https://github.com/liberodark/nixpkgs-review-gha/actions/runs/17515795954/attempts/1#summary-49753296188

selinux_no_auto_detect.diff :

```
diff --git a/GNUmakefile b/GNUmakefile
index 20dc731d3..400e5b84f 100644
--- a/GNUmakefile
+++ b/GNUmakefile
@@ -69,19 +69,6 @@ TOYBOX_SRC  := $(TOYBOX_ROOT)/toybox-$(TOYBOX_VER)
 #------------------------------------------------------------------------
 OS ?= $(shell uname -s)
 
-ifdef SELINUX_ENABLED
-	override SELINUX_ENABLED := 0
-# Now check if we should enable it (only on non-Windows)
-	ifneq ($(OS),Windows_NT)
-		ifeq ($(shell if [ -x /sbin/selinuxenabled ] && /sbin/selinuxenabled 2>/dev/null; then echo 0; else echo 1; fi),0)
-			override SELINUX_ENABLED := 1
-$(info /sbin/selinuxenabled successful)
-	    else
-$(info SELINUX_ENABLED=1 but /sbin/selinuxenabled failed)
-		endif
-	endif
-endif
-
 # Possible programs
 PROGS       := \
 	base32 \
@@ -200,8 +187,10 @@ endif
 
 ifneq ($(OS),Windows_NT)
 	PROGS := $(PROGS) $(UNIX_PROGS)
+	ifeq ($(SELINUX_ENABLED),1)
 # Build the selinux command even if not on the system
-	PROGS := $(PROGS) $(SELINUX_PROGS)
+		PROGS := $(PROGS) $(SELINUX_PROGS)
+	endif
 # Always use external libstdbuf when building with make (Unix only)
 	CARGOFLAGS += --features feat_external_libstdbuf
 endif
```

Best Regards
