From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: redmine: Fails to start after update
Date: Sun, 18 Jan 2026 11:51:35 +0000
Message-ID: <481126.c3765210136@nixpkgs.nixlore.dev>
In-Reply-To: <481126@nixpkgs.nixlore.dev>
References: <481126@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/481126#issuecomment-3765210136
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd-tmpfilesd is the wrong tool here. It's for state bound to the lifetime of the NixOS generation, not the the lifetime of a single service.

Either:

1. make the lifetime of the state scoped to the generation (tmpfilesd + boot-lifetime directory)
2. create the state in a manner scoped to the service before service start (e.g. ExecStartPre= and manual script; not aware of state declaration means bound to the lifetime of a service).

I've stumbled upon RuntimeDirectoryPreserve= which might do 1..

***

I'm a bit confused about what that state actually is and why it needs to be bound to the lifetime of the service rather than the lifetime of the NixOS generation. This feels like an xy-problem.
