From: "arianvp" <arianvp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] audit: 4.1.1-unstable-2025-08-01 -> 4.1.2, cleanup
Date: Mon, 15 Sep 2025 08:40:33 +0000
Message-ID: <441506.c3291054869@nixpkgs.nixlore.dev>
In-Reply-To: <441506@nixpkgs.nixlore.dev>
References: <441506@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/441506#issuecomment-3291054869
X-GitHub-Login: arianvp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Auditd is implemented as a classic self-forking daemon and uses forking for readiness notification that audit logging is setup and working.  The contract is that if you order after the audit service that audit logging is working.

With Type=exec and simple you dont get that guarantee 

An alternative would be Type=notify but they don't have integration with sd_notify (at the moment).
