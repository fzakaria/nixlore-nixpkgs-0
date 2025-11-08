From: "Defelo" <Defelo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evil-winrm-py: init at 1.5.0
Date: Sat, 08 Nov 2025 22:50:01 +0000
Message-ID: <459876.r3438960170@nixpkgs.nixlore.dev>
In-Reply-To: <459876@nixpkgs.nixlore.dev>
References: <459876@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/459876#pullrequestreview-3438960170
X-GitHub-Login: Defelo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`setup.py` seems to define two `entry_points` (https://github.com/adityatelange/evil-winrm-py/blob/main/setup.py#L39-L44), so two binaries are created in `$out/bin/`. Since both `entry_points` point to exactly the same function, would it make sense to remove one of them (probably `ewp`) to avoid this redundancy? The readme only mentions `evil-winrm-py` anyway, so the user probably doesn't even expect there to be an `ewp` binary.
