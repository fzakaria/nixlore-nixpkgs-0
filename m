From: "ooonea" <ooonea@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] zfs: enable libudev support in userspace
Date: Wed, 11 Nov 2026 18:32:27 +0000
Message-ID: <578121.c6804088076@nixpkgs.nixlore.dev>
In-Reply-To: <578121@nixpkgs.nixlore.dev>
References: <578121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/578121#issuecomment-6804088076
X-GitHub-Login: ooonea
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproduced the failing Amazon ZFS image build. The image builder does not start udev, which libudev-enabled ZFS needs. Fix: #586737. It starts udev with the stock storage rules before pool creation and refreshes the boot filesystem metadata before mounting it. The patched x86_64 image build and a separate read-only import of its root VHD pass.

AI-assisted: OpenAI Codex.
