From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nginx: add acmeS3BucketHost option to virtualHosts
Date: Fri, 03 Jul 2026 16:47:54 +0000
Message-ID: <536986.c4878126609@nixpkgs.nixlore.dev>
In-Reply-To: <536986@nixpkgs.nixlore.dev>
References: <536986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/536986#issuecomment-4878126609
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah right, the vhost for ACME HTTP-01 doesn't use structured config.
I wonder if we could make it use of structured config for that such that you can do this yourself in nixos config.

That being said, let's take a step back first: can you elaborate what you need the nginx for in the first place here? As far as I understand this, you can offload the HTTP-01 challenge to something that's already publicly served (the bucket) so that you can get a cert signed by a CA without needing the whole nginx thing yourself. In other words, what's the use-case for having an nginx plus this option?
