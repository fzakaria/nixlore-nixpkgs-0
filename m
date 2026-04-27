From: "secufoe" <secufoe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Only patchShebangs if interpreter/shell is in [native]buildInputs
Date: Mon, 27 Apr 2026 07:41:43 +0000
Message-ID: <513898@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/513898
X-GitHub-Login: secufoe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Currently `patchShebangs` will patch all `sh` shebangs in native builds and insert the bash from stdenv. However this leads to inconsistent behavior between native builds and cross builds. In cross builds it will only work if some provider of `sh` is in `buildInputs`, otherwise the shebang will be left untouched (silently).

I propose only using interpreters explicitly added to the [native]buildInputs. This would make the package's intentions very clear and avoid inconsistencies in cross builds.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/513898
