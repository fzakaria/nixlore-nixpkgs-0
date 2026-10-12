From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] openvino: disable LTO on aarch64
Date: Mon, 12 Oct 2026 21:39:31 +0000
Message-ID: <573300.c6133102144@nixpkgs.nixlore.dev>
In-Reply-To: <573300@nixpkgs.nixlore.dev>
References: <573300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/573300#issuecomment-6133102144
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Before we blanket disable LTO I think we should investigate.

I think this could have been a regression of the GCC16 bump, which could be fixed by https://build.opensuse.org/projects/openSUSE/packages/openvino/files/openvino-gcc16-aarch64-autovec.patch?expand=1.

If that doesn't work we can still try `ENABLE_SVE` instead of going for LTO.
