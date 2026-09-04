From: "nikstur" <nikstur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libpcap: revert "enable RDMA for all supported platforms"
Date: Fri, 04 Sep 2026 14:44:24 +0000
Message-ID: <559864.c5542125345@nixpkgs.nixlore.dev>
In-Reply-To: <559864@nixpkgs.nixlore.dev>
References: <559864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/559864#issuecomment-5542125345
X-GitHub-Login: nikstur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed perl from rdma-core here: https://github.com/NixOS/nixpkgs/pull/559880

At least this problem should be solved. 

However, rdma-core adds 8MIB to the closure of libpcap and will probably used by almost noone. So I still think it's better to not build libpcap with rdma support by default and instead introduce something like libpcapFull. Arch and Debian both do not links against rdma-core by default.
