From: "GrimmTheShrimp" <GrimmTheShrimp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/audit{,d}: add `package` option
Date: Thu, 08 Jan 2026 23:23:53 +0000
Message-ID: <476568.c3726348464@nixpkgs.nixlore.dev>
In-Reply-To: <476568@nixpkgs.nixlore.dev>
References: <476568@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/476568#issuecomment-3726348464
X-GitHub-Login: GrimmTheShrimp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is two modules, because there is audit in the kernel and audit for the user-space daemon. We use `auditd` basically only for `auditctl` command in the audit module, to load rules. While in the user-space daemon, it is launched as its own service to expose e.g. the audit socket. `auditd` certainly needs a package option. I am not sure `audit` needs the package option, because `auditctl` is just a thin wrapper around kernel API. However, if there are two package options, they certainly should not be synced.
