From: "MarcelCoding" <MarcelCoding@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos: completely remove systemd-udev-settle.service
Date: Sun, 29 Mar 2026 05:12:27 +0000
Message-ID: <504510.c4149453762@nixpkgs.nixlore.dev>
In-Reply-To: <504510@nixpkgs.nixlore.dev>
References: <504510@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/504510#issuecomment-4149453762
X-GitHub-Login: MarcelCoding
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue with ifstate only occured on one physical hardware. I wasn't able to create a test for it. The problem is that ifstate is not a daemon and therefore is not able to handle late device initialization. It runs once and then exits. 

Adding this dependency way the only solution I found till now. 

I have to test this change on some physical devices.
