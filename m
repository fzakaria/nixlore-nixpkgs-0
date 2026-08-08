From: "RealDaroche" <RealDaroche@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kdePackages.kio-s3: init at 1.0.2
Date: Sat, 08 Aug 2026 18:16:05 +0000
Message-ID: <549621.c5227459576@nixpkgs.nixlore.dev>
In-Reply-To: <549621@nixpkgs.nixlore.dev>
References: <549621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549621#issuecomment-5227459576
X-GitHub-Login: RealDaroche
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added an override for `aws-sdk-cpp` to prevent the 400MB+ dependency.

As a side effect, this also disables the calls to the amazon IMDS servers (checked via `tcpdump -n -i any host 169.254.169.254`) as the SDK now no longer has the EC2 modules. This is probably desirable for a desktop module, upstream doesn't do anything to prevent pings to the IMDS.
