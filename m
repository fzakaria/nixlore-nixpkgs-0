From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hdf5_2: init at 2.2.0
Date: Sun, 05 Apr 2026 20:23:02 +0000
Message-ID: <482818.c4189473033@nixpkgs.nixlore.dev>
In-Reply-To: <482818@nixpkgs.nixlore.dev>
References: <482818@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/482818#issuecomment-4189473033
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> For reference #506802.
> 

Thanks for the fixes.

> hdf5-config.cmake is broken for splitted outputs, we have to make a patch to upstream to change CMAKE_INSTALL_PREFIX to CMAKE_INSTALL_*DIR to support splitted outputs.
> 
> "bin" take 1M "dev" take 2.5M, i think we can stand with one outputs "out".

Eventually the impact will be much more than 2.5M, since any runtime closure will pull in all the dev inputs (i.e. gcc, etc.). I'll see if I can create a patch.
