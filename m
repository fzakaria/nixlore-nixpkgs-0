From: "benaryorg" <benaryorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: ceph
Date: Thu, 01 Oct 2026 14:28:24 +0000
Message-ID: <569044.c5933533542@nixpkgs.nixlore.dev>
In-Reply-To: <569044@nixpkgs.nixlore.dev>
References: <569044@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/569044#issuecomment-5933533542
X-GitHub-Login: benaryorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Correct me if I'm wrong, but it looks like:

- *rocksdb* dropped an include
- *ceph* still requires the type definitions from that include but doesn't include it directly
- *ceph* fixed this by adding the include back to their fork of *rocksdb*
- *nixpkgs* fails to build *ceph* because we use *rocksdb* directly rather than the *ceph* fork of it

I don't have time to dig into this right now, however to properly ship the security fix of Ceph 20.2.4 we have to get a working build out.
