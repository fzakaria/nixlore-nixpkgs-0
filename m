From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Reapply "nixos/wrappers: enforce target executable is ELF"
Date: Mon, 12 Oct 2026 08:22:15 +0000
Message-ID: <570085.c6120491159@nixpkgs.nixlore.dev>
In-Reply-To: <570085@nixpkgs.nixlore.dev>
References: <570085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570085#issuecomment-6120491159
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Working as intended - you don't want a capability wrapper which allows basically anything to gain `cap_net_raw` via `$PYTHONPATH`. You can work around this either using `programs.iotop.package = pkgs.iotop-c;`, or adding `makeBinaryWrapper` on `iotop` to unset `$PYTHONPATH` and sanitizing other python-specific env vars on that package specifically. The goal is to eventually get rid of the wrapper C programs (#570566), so while we could currently strip `$PYTHONPATH` there, that won't stay around for much longer and allowing anything to gain capabilities is dangerous.
