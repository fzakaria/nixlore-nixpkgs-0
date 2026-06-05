From: "AgentElement" <AgentElement@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] jai-jail: init at 0.3
Date: Fri, 05 Jun 2026 22:00:34 +0000
Message-ID: <504873.c4635894934@nixpkgs.nixlore.dev>
In-Reply-To: <504873@nixpkgs.nixlore.dev>
References: <504873@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504873#issuecomment-4635894934
X-GitHub-Login: AgentElement
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@andersk Good catch. After reading through the upstream autoconf config, this check exists to determine the type of user in sysusers.d. After reading through sysusers.d (5), I think this should always evaluate to type `u!` as long as the systemd version is >= 257 at build time. It was defaulting to the less secure `u` before.
