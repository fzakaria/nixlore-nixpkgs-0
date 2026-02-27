From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd: Connection to the local host terminated.
Date: Fri, 27 Feb 2026 00:45:39 +0000
Message-ID: <493934.c3970080947@nixpkgs.nixlore.dev>
In-Reply-To: <493934@nixpkgs.nixlore.dev>
References: <493934@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/493934#issuecomment-3970080947
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Okay maybe `util-linux`  autotools config is just broken? It indeed doesn't link against libpam; it only pulls in the headers? What in the actual...

https://github.com/util-linux/util-linux/blob/a155a7079b62e774e47d131dbbe09fac3a92c6cc/configure.ac#L1340

Contrast that to the same rule in the meson build, which does link against `libpam`

https://github.com/util-linux/util-linux/blob/a155a7079b62e774e47d131dbbe09fac3a92c6cc/pam_lastlog2/meson.build#L33
