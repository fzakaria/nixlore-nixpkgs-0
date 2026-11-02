From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] stalwart_1_0: 1.0.0 -> 1.1.1; stalwart_1_0.webui: 2.0.0 -> 2.0.5; stalwart_1_0.spam-filter: 3.0.3 -> 3.0.4; stalwart_1_0: rename to `stalwart_1`; stalwart_1_0.webui: rename to `stalwart_1.webui`; stalwart_1_0.spam-filter: rename to `stalwart_1.spam-filter`
Date: Mon, 02 Nov 2026 23:04:07 +0000
Message-ID: <582349.c6590719809@nixpkgs.nixlore.dev>
In-Reply-To: <582349@nixpkgs.nixlore.dev>
References: <582349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/582349#issuecomment-6590719809
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > > appears rocksdb 11 will be needed, will investigate later
> > 
> > 
> > #576026
> 
> beginning to wonder if it's absolutely necessary to build `stalwart_*` with `rocksdb` from nixpkgs. I couldn't find any history behind why we need to specify these environment variables:
> 
> ```
>     ROCKSDB_INCLUDE_DIR = "${rocksdb}/include";
>     ROCKSDB_LIB_DIR = "${rocksdb}/lib";
> ```
> 
> I asked upstream about this awhile ago [1], and their accepted answer:
> 
> > Stalwart’s store crate pins rocksdb = "0.24" with the multi-threaded-cf feature, and that crate normally vendors/bundles its own compatible RocksDB version rather than expecting an arbitrary external one supplied via ROCKSDB_INCLUDE_DIR/ROCKSDB_LIB_DIR.
> 
> Does NixOS not with bundled rocksdb, somehow?
> 
> [1] https://support.stalw.art/t/stalwart-does-not-build-with-rocksdb-11-x-x-libraries/930/2?u=debtquity

Nixpkgs do prefer to use system libraries over vendored/bundled ones, since in case of security vulnerabilities or other severe bugs, we can update these libraries without waiting for upstream to cut a new release. I think on staging-next we are also moving to force using system libraries for many of the popular (and critical libraries), say openssl or aws-lc.
