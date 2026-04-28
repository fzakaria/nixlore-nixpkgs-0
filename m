From: "alemonmk" <alemonmk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openbao: patch to allow in-store plugin binaries
Date: Tue, 28 Apr 2026 15:33:24 +0000
Message-ID: <513848.c4336759270@nixpkgs.nixlore.dev>
In-Reply-To: <513848@nixpkgs.nixlore.dev>
References: <513848@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/513848#issuecomment-4336759270
X-GitHub-Login: alemonmk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I would expect you to still run into version conflicts of the plugin catalog or OpenBao being upset because you ripped all the previous version from under its feet

Right, I forgot that those are heavily versioned.

> Meaning the checksum for https://github.com/openbao/openbao-plugins/pkgs/container/openbao-plugin-secrets-aws/544394368?tag=v0.2.0 is also in checksums-secrets-aws.txt from https://github.com/openbao/openbao-plugins/releases/tag/secrets-aws-v0.2.0.

Honestly, I have trust issue with those.
First, I don't know how a OCI image's checksuming was done, is it hash-then-tgz, or tgz-then-hash?
Second, the checksums-\*.txt lists sums of all the published archive, but there's `./LICENSE` in the archive which does not exist in OCI image according to Containerfile.
I saw people saying checksums-\*.txt can be directly used but I cannot believe it.

My sincere apology for what looks like using pull request like an issue, I was frustrated with this particular issue and came up with this not so useful workaround. Guess the best one can do is download the release tgz and checksum the executable then declare the OCI image.
