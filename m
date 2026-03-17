From: "daylinmorgan" <daylinmorgan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] nim: huge refactor of packages
Date: Tue, 17 Mar 2026 19:47:24 +0000
Message-ID: <496960.rc2949200255@nixpkgs.nixlore.dev>
In-Reply-To: <496960.patch.80f829b69a5c@nixpkgs.nixlore.dev>
References: <496960@nixpkgs.nixlore.dev> <496960.patch.80f829b69a5c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/496960#discussion_r2949200255
X-GitHub-Login: daylinmorgan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ni/nim_lk/nil.patch b/pkgs/by-name/ni/nim_lk/nil.patch

Seems like maybe you misunderstood the error here...

the removed procedure was the `isNil` for strings which was only on line 570:

```patch
diff --git a/src/nim_lk.nim b/src/nim_lk.nim
index 24be263796..92ea1d4e96 100644
--- a/src/nim_lk.nim
+++ b/src/nim_lk.nim
@@ -567,7 +567,7 @@
   let comp = bom.getComponent(bomRef, byName)
   assert not comp.isNil
   var bomRef = comp{"bom-ref"}.getStr
-  assert not bomRef.isNil
+  assert bomRef != ""
   var suitableRefFound = false
   let extRefs = comp{"externalReferences"}
   for extRef in extRefs.elems:
```
