From: "oskarwires" <oskarwires@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: claude-code: sandbox lacks permissions
Date: Fri, 17 Apr 2026 15:33:26 +0000
Message-ID: <510938.c4269331960@nixpkgs.nixlore.dev>
In-Reply-To: <510938@nixpkgs.nixlore.dev>
References: <510938@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/510938#issuecomment-4269331960
X-GitHub-Login: oskarwires
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduced. This is a known upstream bug ([anthropics/claude-code#43367](https://github.com/anthropics/claude-code/issues/43367)), the npm tarball ships apply-seccomp as mode 0644, so bash refuses to exec it :/. The binary was introduced in 2.1.96 and has shipped with incorrect permissions in every version since, I'll push a nixpkgs fix shortly as a workaround!
