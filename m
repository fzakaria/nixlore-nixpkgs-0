From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rdma-core: fix Python discovery when cross compiling
Date: Tue, 13 Oct 2026 00:09:59 +0000
Message-ID: <572620.rc4253442516@nixpkgs.nixlore.dev>
In-Reply-To: <572620.rc4253407628@nixpkgs.nixlore.dev>
References: <572620@nixpkgs.nixlore.dev> <572620.rc4253407628@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/572620#discussion_r4253442516
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/rd/rdma-core/fix-cross-python.patch b/pkgs/by-name/rd/rdma-core/fix-cross-python.patch
> @@ -0,0 +1,16 @@
> [...]
> +@@ -231,7 +231,11 @@ if (${CMAKE_VERSION} VERSION_LESS "3.12")
> +         FIND_PACKAGE(PythonLibs ${PYTHON_VERSION_MAJOR}.${PYTHON_VERSION_MINOR} EXACT)
> + elseif (${CMAKE_VERSION} VERSION_GREATER_EQUAL "3.12")
> +         set(Python_EXECUTABLE ${PYTHON_EXECUTABLE})
> +-        FIND_PACKAGE(Python 3 REQUIRED COMPONENTS Interpreter OPTIONAL_COMPONENTS Development)
> ++        if(NO_PYVERBS)
> ++            FIND_PACKAGE(Python 3 REQUIRED COMPONENTS Interpreter)
> ++        else()

Ah, sorry, I just saw that upstream actually uses `NO_PYVERBS` elsewhere.
