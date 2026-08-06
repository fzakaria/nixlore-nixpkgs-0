From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] esphome: 2026.6.5 -> 2026.8.0
Date: Thu, 06 Aug 2026 12:35:01 +0000
Message-ID: <549709.c5204693194@nixpkgs.nixlore.dev>
In-Reply-To: <549709@nixpkgs.nixlore.dev>
References: <549709@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/549709#issuecomment-5204693194
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried building one of my esphome devices with the device builder, and it complained about python dependency mismatches on an S3 mini. It wanted e.g. `cryptography>=1,<45` and found `cryptography==49.0.0` (our nixpkgs version).

With the changes around the device-builder I'm opposed to backporting any newer version and would much rather add `meta.knownVulnerabilities` and keep the dashboard alive for these users. Its removal is the bigger breaking change I would imagine.
