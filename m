From: "Thiago Kenji Okada" <thiagokokada@gmail.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 33/46] nixos-rebuild-ng: use Enum instead of class for PRESERVE_ENV
Date: Wed, 25 Feb 2026 19:07:14 +0000
Message-ID: <494120.patch.20a16e726574@nixpkgs.nixlore.dev>
In-Reply-To: <494120@nixpkgs.nixlore.dev>
References: <494120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/494120/commits/20a16e7265747561c94b3642393614f08afad2e9
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

---
 .../src/nixos_rebuild/process.py              | 23 ++++++++++---------
 1 file changed, 12 insertions(+), 11 deletions(-)

diff --git a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
index 2449c69cbeae..75b4e2b96823 100644
--- a/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
+++ b/pkgs/by-name/ni/nixos-rebuild-ng/src/nixos_rebuild/process.py
@@ -7,8 +7,9 @@ import shlex
 import subprocess
 from collections.abc import Mapping, Sequence
 from dataclasses import dataclass
+from enum import Enum
 from ipaddress import AddressValueError, IPv6Address
-from typing import Final, Self, TextIO, TypedDict, Unpack, override
+from typing import Final, Literal, Self, TextIO, TypedDict, Unpack, override
 
 from . import tmpdir
 
@@ -24,15 +25,20 @@ SSH_DEFAULT_OPTS: Final = [
 ]
 
 
-class _PreserveEnv:
-    __slots__ = ()
+class _Env(Enum):
+    PRESERVE_ENV = "PRESERVE"
 
     @override
     def __repr__(self) -> str:
-        return "PRESERVE"
+        return self.value
+
+
+PRESERVE_ENV: Final = _Env.PRESERVE_ENV
 
 
-PRESERVE_ENV: Final = _PreserveEnv()
+type Arg = str | bytes | os.PathLike[str] | os.PathLike[bytes]
+type Args = Sequence[Arg]
+type EnvValue = str | Literal[_Env.PRESERVE_ENV]
 
 
 @dataclass(frozen=True)
@@ -44,11 +50,6 @@ class _RawShellArg:
         return self.value
 
 
-type Arg = str | bytes | os.PathLike[str] | os.PathLike[bytes]
-type Args = Sequence[Arg]
-type EnvValue = str | _PreserveEnv
-
-
 @dataclass(frozen=True)
 class Remote:
     host: str
@@ -253,7 +254,7 @@ def _resolve_env_local(env: dict[str, EnvValue]) -> dict[str, str]:
     result: dict[str, str] = {}
 
     for k, v in env.items():
-        if isinstance(v, _PreserveEnv):
+        if v == PRESERVE_ENV:
             cur = os.environ.get(k)
             if cur is not None:
                 result[k] = cur
