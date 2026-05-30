From: "sempiternal-aurora" <sempiternal-aurora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnat: 13.2.0 -> 15.2.0, bootstrap with gnat-bootstrap15/16
Date: Sat, 30 May 2026 04:10:31 +0000
Message-ID: <525156.c4581609259@nixpkgs.nixlore.dev>
In-Reply-To: <525156@nixpkgs.nixlore.dev>
References: <525156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/525156#issuecomment-4581609259
X-GitHub-Login: sempiternal-aurora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current state of these changes:
- gnat14, gnat15 and gnat16 evaluate and build on `x86_64-linux`
  - gnat13 fails until #525243 merges, which will fix it.
- gnat13, gnat14 and gnat15 evaluate and build on `aarch64-darwin`
  - gnat16 fails because we don't have iains patches for that branch yet. Will be fixed when they appear.
- gnat14, gnat15 and gnat16 evaluate and build on `x86_64-darwin`
  - gnat13 fails because the iains patches need to be applied before the ada dylib patches. Will be fixed by #519065
  
Also, the xmlada build is just unconditionally failing on darwin right now, as it seems that gprbuild is reaching some kind of deadlock whenever it's called. Will need to investigate.
