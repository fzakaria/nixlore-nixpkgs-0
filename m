From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Where should DLLs be installed?
Date: Tue, 03 Nov 2026 16:31:20 +0000
Message-ID: <431820.c6609616946@nixpkgs.nixlore.dev>
In-Reply-To: <431820@nixpkgs.nixlore.dev>
References: <431820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/431820#issuecomment-6609616946
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am realizing we may need to start patching pkg-config files so they look like this:
```pkg-config
Name: foo
Description: The Foo Library
Version: 1.0.0
Cflags: -I${prefix}/include
Libs: -L${dynamic_libdir} -lfoo
Libs.private: -L${static_libdir}
```
