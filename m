From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] xiphos: 4.3.2 -> 4.4.0, biblesync 2.1.0 -> 2.2.0
Date: Tue, 11 Aug 2026 04:08:22 +0000
Message-ID: <548658.c5248875155@nixpkgs.nixlore.dev>
In-Reply-To: <548658@nixpkgs.nixlore.dev>
References: <548658@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/548658#issuecomment-5248875155
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to track it down to an issue in libuuid handling. On Linux it is a separate library but on macOS it is included in the standard C++ library and headers. When it would find those headers, it would screw with the proper header include orders. So for now I'm patching it out of the build on Darwin. I will work upstream to fix the detection properly for the next release.
