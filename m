From: "David-Moody" <David-Moody@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextflow: Incorrect default permissions in the nextflow auth login command
Date: Wed, 16 Sep 2026 12:08:56 +0000
Message-ID: <563872.c5697170017@nixpkgs.nixlore.dev>
In-Reply-To: <563872@nixpkgs.nixlore.dev>
References: <563872@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/563872#issuecomment-5697170017
X-GitHub-Login: David-Moody
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nextflow can be updated to >= 26.04.3 to fix the CVE. 26.04.6 is available, so will just jump to that. There is also 25.10.6, which has the fix on the same major version, so that can be used for the backport to 26.05. Alternatively, both can just be updated to 26.04.6, but I don't see any specific rules on backporting a major update. Going from major version 25 -> 26, has this change which is highly disruptive:

- Enable v2 syntax parser by default ([#6643](https://github.com/nextflow-io/nextflow/pull/6643)) [ [#295f173 ](https://github.com/nextflow-io/nextflow/commit/295f17307c2d0effc3e7bd93923550a3cb47b14c) ]

So backporting 25.10.6 makes more sense.
