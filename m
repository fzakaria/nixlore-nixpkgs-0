From: "emilazy" <emilazy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] linux: generate deterministic module signatures and certificates
Date: Tue, 13 Oct 2026 02:04:00 +0000
Message-ID: <571181.c6136530265@nixpkgs.nixlore.dev>
In-Reply-To: <571181@nixpkgs.nixlore.dev>
References: <571181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/571181#issuecomment-6136530265
X-GitHub-Login: emilazy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fixed, thanks! The ZFS build is a bit convoluted. Another option would be to detect when the files are missing and skip generating `modules.cer` (or generate one without that module’s certificate), but that seems fairly error‐prone. The failure here is indicative of `kernelModuleMakeFlags` not being propagated down properly, which is ~always going to be a packaging bug anyway, so it’s probably good that this catches it.
