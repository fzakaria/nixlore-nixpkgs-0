From: "geri1701" <geri1701@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] exiv2: fix i686-linux build
Date: Fri, 04 Sep 2026 20:17:18 +0000
Message-ID: <538986.c5545975436@nixpkgs.nixlore.dev>
In-Reply-To: <538986@nixpkgs.nixlore.dev>
References: <538986@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/538986#issuecomment-5545975436
X-GitHub-Login: geri1701
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> [LastTest.log](https://github.com/user-attachments/files/31822040/LastTest.log) I see lots of ENOMEM in `mmap()` calls. The machine has around 60G available memory, so it's more likely that the 32-bit space is being too tight?

Thanks. Your log helped me reproduce the likely cause: stat() returning EOVERFLOW on i686 for a high inode number. The updated PR fixes this with _FILE_OFFSET_BITS=64. Could you test it again on the Zen 3 machine?
