From: "MarkRijckenberg" <MarkRijckenberg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opendataloader-pdf: Update mvnHash
Date: Wed, 03 Jun 2026 10:00:29 +0000
Message-ID: <523611.c4611157663@nixpkgs.nixlore.dev>
In-Reply-To: <523611@nixpkgs.nixlore.dev>
References: <523611@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/523611#issuecomment-4611157663
X-GitHub-Login: MarkRijckenberg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One more thing that might be interesting to note.
Compare
https://mvnrepository.com/artifact/org.opendataloader/opendataloader-pdf-core/2.2.1/dependencies
to
https://mvnrepository.com/artifact/org.opendataloader/opendataloader-pdf-core/2.4.7/dependencies
It jumps from 3 dependencies to 6 compile dependencies.
See https://mvnrepository.com/artifact/org.opendataloader/opendataloader-pdf-core/2.4.7/changes?compare=2.2.1
Maybe it is better to ask upstream to ensure version pinning on all 6 dependencies for version 2.4.7 instead of just version pinning for the 3 dependencies for 2.2.1? And then upgrade opendataloader-pdf to version 2.4.7?

And https://mvnrepository.com/artifact/org.opendataloader/opendataloader-pdf-core/2.2.1/dependencies shows three compile dependencies for org.opendataloader:opendataloader-pdf-core:2.2.1:

com.squareup.okhttp3:okhttp:4.12.0
org.verapdf:validation-model:[1.31.0,1.32.0-RC)
org.verapdf:wcag-validation:[1.31.0,1.32.0-RC)

The version ranges for compile dependencies org.verapdf:validation-model and org.verapdf:wcag-validation could be causing the reproducible build issues for the 2.2.1 build.

https://mvnrepository.com/artifact/org.opendataloader/opendataloader-pdf-core/2.4.7/dependencies does not show version ranges for any dependencies. So I suggest skipping version 2.2.1 and upgrading directly to 2.4.7.....
