From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking: Vendored OpenSSL libraries
Date: Mon, 05 Oct 2026 16:40:29 +0000
Message-ID: <570550.c5998850722@nixpkgs.nixlore.dev>
In-Reply-To: <570550@nixpkgs.nixlore.dev>
References: <570550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/570550#issuecomment-5998850722
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the security room:

> After looking around the strings output of libssl and co. I don't see a great way of finding the version it was built with, so unsure if there's a good automated way of extracting it. Luckily there's not too many so poking around the source repos wouldn't be too bad

This should do the trick:

```ruby
#!/usr/bin/env nix-shell
#!nix-shell -p 'ruby.withPackages (rp: with rp; [ffi])'
#!nix-shell -i ruby

require "ffi"

def load_library(lib)
  Module.new do
    extend FFI::Library
    extend self
    ffi_lib lib

    # NOTE: This is not built into all OpenSSL builds.
    #attach_function(:version, :'OpenSSL_version', [], :string)
    # So instead we can use these:
    attach_function(:version_major, :'OPENSSL_version_major', [], :int)
    attach_function(:version_minor, :'OPENSSL_version_minor', [], :int)
    attach_function(:version_patch, :'OPENSSL_version_patch', [], :int)
    attach_function(:version_pre_release, :'OPENSSL_version_pre_release', [], :string)
    attach_function(:version_build_metadata, :'OPENSSL_version_build_metadata', [], :string)

    def full_version
      [
        version_major,
        version_minor,
        version_patch,
      ].join(".")
    end
  end
end

ARGV.each do |path|
  lib = load_library(path)
  puts "Path: #{path.inspect()}"
  puts "Version: #{lib.full_version()}"
end
```

```
.../nixpkgs/nixos-unstable $ ./ssl_version.rb $(readlink -f ./result*/lib/libssl.so)
Path: "/nix/store/8rfsypg1qj64n6yagj71cbrwxjcig28h-openssl-4.0.3/lib/libssl.so.4"
Version: 4.0.3
Path: "/nix/store/k6gk21pqwc61xlraavcjcia70vbjbzii-openssl-3.6.5/lib/libssl.so.3"
Version: 3.6.5
```
