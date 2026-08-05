From: "baloo" <baloo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Tracking:_End=E2=80=90to=E2=80=90end_NixOS_boot_security?=
Date: Wed, 05 Aug 2026 22:38:23 +0000
Message-ID: <549372.c5198192972@nixpkgs.nixlore.dev>
In-Reply-To: <549372@nixpkgs.nixlore.dev>
References: <549372@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/549372#issuecomment-5198192972
X-GitHub-Login: baloo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is a fantastic job! Thank for you for leading the way.

One thing I'd like to see in the UDS protocol of autopen would be the support for multiple messages. Specifically for the signature of kernel modules, I'd like to see all the modules be submitted for signature in a single multipart payload. They should all be signed, or none. I believe this is easier for audit and also failure cases:
 - A single event for all modules instead of an event per module in an audit log is easier to track.
 - The whole set needs to be signed to succeed, otherwise there needs to be a retry logic on the client side of the UDS.

I think a signature format (along with options) in the autopen request would be nice:
 - Kernel modules and PE files are signed using pkcs7/cms documents (detached signature), the "signer" interface should produce those documents.
   - Windows PE signature has support for countersignatures to provide signed timestamps. Those countersignatures are fields placed in the CMS.
 - Linux IMA is its own kind of signature scheme (raw ecdsa signature iirc), if we ever wanted to support that.
 - GPG signatures could be used in the future (debian package repos, RPMs, ...)
