From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apptainer: run container meets unknown userid
Date: Sat, 04 Oct 2025 22:17:47 +0000
Message-ID: <429302.c3368572329@nixpkgs.nixlore.dev>
In-Reply-To: <429302@nixpkgs.nixlore.dev>
References: <429302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/429302#issuecomment-3368572329
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 
> Using `strace` will find that apptainer can't find `libnss_sss.so.2`.

Can you describe the host? I've run into similar problems in the past where the host was using winbind for authentication, hence the need for `libnss_sss.so.2`. IIRC on some hosts I managed to get it working by adding the host's `libnss_sss.so.2` to `LD_PRELOAD`, and on others that failed and I constructed an `/etc/passwd` for my container.
