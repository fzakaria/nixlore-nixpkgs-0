From: "kuflierl" <kuflierl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libaom: 3.12.1 -> 3.15.0
Date: Tue, 21 Jul 2026 09:52:11 +0000
Message-ID: <521697.c5032550263@nixpkgs.nixlore.dev>
In-Reply-To: <521697@nixpkgs.nixlore.dev>
References: <521697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/521697#issuecomment-5032550263
X-GitHub-Login: kuflierl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alright, it seems that they added cmake build files, especially lib/cmake/AOM/AOMTargets-release.cmake, Which on line 26 has the following line:
```
list(APPEND _cmake_import_check_files_for_AOM::aom_static "/nix/store/zwlv2k2k7fax234fdzawzcxxg5i2zvhi-libaom-3.14.1/lib/libaom.a" )
```

It seems to assume that the static library is located in the `out` output.
