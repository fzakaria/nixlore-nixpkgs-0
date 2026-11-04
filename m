From: "Vitalik-Hakim" <Vitalik-Hakim@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pysftp: Broken package due to paramiko update
Date: Wed, 04 Nov 2026 02:34:34 +0000
Message-ID: <499692.c6620984778@nixpkgs.nixlore.dev>
In-Reply-To: <499692@nixpkgs.nixlore.dev>
References: <499692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/499692#issuecomment-6620984778
X-GitHub-Login: Vitalik-Hakim
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

paramiko 4.0 removed `DSSKey`, and pysftp 0.2.9 imports it when it loads, so `import pysftp` fails on any fresh install. pysftp's last release was in July 2016.

I maintain [pysftp-ng](https://github.com/Vitalik-Hakim/pysftp-ng), a drop-in fork that keeps the `pysftp` module and its API and works with paramiko 3.4 to 5.x. Switching only changes the dependency: replace `pysftp` with `pysftp-ng`. If you'd rather not change packages, pinning `paramiko<4` works for now.
