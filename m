From: "81reap" <81reap@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mysql97: init at 9.7.2
Date: Thu, 15 Oct 2026 04:55:57 +0000
Message-ID: <574249.c6184738956@nixpkgs.nixlore.dev>
In-Reply-To: <574249@nixpkgs.nixlore.dev>
References: <574249@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/574249#issuecomment-6184738956
X-GitHub-Login: 81reap
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Most of these files are copied as is from MySQL 8.4. To help review the changes I have created this diff https://www.diffchecker.com/nZlpAxXs/

The changes are ::
- Sets `strictDep` and `__structuredAttrs`, which `nixpkgs-vet` requires for new packages.
- Moves `cctools`, `darwin.developer_cmds` and `darwin.DarwinTools` to `nativeBuildInputs`. They provide `libtool`, `rpcgen`, and `sw_vers` to the build.
- Adds `protobuf_21` to `nativeBuildInputs`, because the build runs `protoc`.
