From: "returntoreality" <returntoreality@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: siril
Date: Tue, 07 Oct 2025 15:07:09 +0000
Message-ID: <449526.c3377345303@nixpkgs.nixlore.dev>
In-Reply-To: <449526@nixpkgs.nixlore.dev>
References: <449526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/449526#issuecomment-3377345303
X-GitHub-Login: returntoreality
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This looks like a fallout from the cmake 4 upgrade. There is a tracking issue for problems with the cmake 4 upgrade: #445447 
The actual failure is for a indirect dependency of siril: libcsptr.
Since siril is built using meson it should not be directly affected by the cmake 4 problems.

Regarding libcsptr: I just had a quick look. In nixpkgs it is only used in criterion and as far as I can tell it is vendored in criterion itself and the meson build of criterion does not even look for libcsptr since 2019. My suggestion would be to simply drop libcsptr as it seems to be unused and remove it from the criterion dependencies. I can try and see if this works later today.
