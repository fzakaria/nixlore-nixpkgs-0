From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nim-unwrapped-2_2: drop pcre
Date: Tue, 02 Jun 2026 17:29:33 +0000
Message-ID: <525960.c4605167754@nixpkgs.nixlore.dev>
In-Reply-To: <525960@nixpkgs.nixlore.dev>
References: <525960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525960#issuecomment-4605167754
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@eclairevoyant here is a patch to add a warning to lib/wrappers/pcre.nim, feel free to change the verbage

```patch
diff --git a/lib/wrappers/pcre.nim b/lib/wrappers/pcre.nim
index 9144f6784..7a74a24da 100644
--- a/lib/wrappers/pcre.nim
+++ b/lib/wrappers/pcre.nim
@@ -471,3 +471,6 @@ proc study*(code: ptr Pcre,
 type
   PPcre* {.deprecated.} = ptr Pcre
   PJitStack* {.deprecated.} = ptr JitStack
+
+{.warning: "Nixpkgs no longer supports pcre v1. You must either provide it yourself or use a third-party regex implementation".}
+
```
