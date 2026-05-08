From: "samestep" <samestep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] libfyaml: fixed building issues
Date: Fri, 08 May 2026 14:59:29 +0000
Message-ID: <515614.c4407431076@nixpkgs.nixlore.dev>
In-Reply-To: <515614@nixpkgs.nixlore.dev>
References: <515614@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/515614#issuecomment-4407431076
X-GitHub-Login: samestep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately this PR does not seem to actually fix the `aarch64-darwin` build for `appstream`. It looks like @lopter confirmed that this fixes it on `x86_64-darwin` when the patch is applied over ab15b5d585fe3e94aebb8b4d8e09e3a3bbe1df53, but when I do the same (omitting the hash mismatch I mentioned earlier) on `aarch64-darwin`, I get this build error:

```
[113/193] Linking target src/libappstream.5.dylib
FAILED: [code=1] src/libappstream.5.dylib 
clang  -o src/libappstream.5.dylib src/libappstream.5.dylib.p/meson-generated_.._as-resources.c.o src/libappstream.5.dylib.p/meson-generated_.._as-enum-types.c.o src/libappstream.5.dylib.p/as-utils.c.o src/libappstream.5.dylib.p/as-cache.c.o src/libappstream.5.dylib.p/as-curl.c.o src/libappstream.5.dylib.p/as-desktop-entry.c.o src/libappstream.5.dylib.p/as-distro-extras.c.o src/libappstream.5.dylib.p/as-file-monitor.c.o src/libappstream.5.dylib.p/as-news-convert.c.o src/libappstream.5.dylib.p/as-profile.c.o src/libappstream.5.dylib.p/as-stemmer.c.o src/libappstream.5.dylib.p/as-tag.c.o src/libappstream.5.dylib.p/as-xml.c.o src/libappstream.5.dylib.p/as-yaml.c.o src/libappstream.5.dylib.p/as-zstd-decompressor.c.o src/libappstream.5.dylib.p/as-agreement.c.o src/libappstream.5.dylib.p/as-agreement-section.c.o src/libappstream.5.dylib.p/as-artifact.c.o src/libappstream.5.dylib.p/as-branding.c.o src/libappstream.5.dylib.p/as-bundle.c.o src/libappstream.5.dylib.p/as-category.c.o src/libappstream.5.dylib.p/as-checksum.c.o src/libappstream.5.dylib.p/as-component.c.o src/libappstream.5.dylib.p/as-component-box.c.o src/libappstream.5.dylib.p/as-content-rating.c.o src/libappstream.5.dylib.p/as-context.c.o src/libappstream.5.dylib.p/as-developer.c.o src/libappstream.5.dylib.p/as-icon.c.o src/libappstream.5.dylib.p/as-image.c.o src/libappstream.5.dylib.p/as-issue.c.o src/libappstream.5.dylib.p/as-launchable.c.o src/libappstream.5.dylib.p/as-metadata.c.o src/libappstream.5.dylib.p/as-pool.c.o src/libappstream.5.dylib.p/as-provided.c.o src/libappstream.5.dylib.p/as-reference.c.o src/libappstream.5.dylib.p/as-relation.c.o src/libappstream.5.dylib.p/as-relation-check-result.c.o src/libappstream.5.dylib.p/as-release.c.o src/libappstream.5.dylib.p/as-release-list.c.o src/libappstream.5.dylib.p/as-review.c.o src/libappstream.5.dylib.p/as-screenshot.c.o src/libappstream.5.dylib.p/as-spdx.c.o src/libappstream.5.dylib.p/as-suggested.c.o src/libappstream.5.dylib.p/as-system-info.c.o src/libappstream.5.dylib.p/as-translation.c.o src/libappstream.5.dylib.p/as-validator.c.o src/libappstream.5.dylib.p/as-validator-issue.c.o src/libappstream.5.dylib.p/as-vercmp.c.o src/libappstream.5.dylib.p/as-version.c.o src/libappstream.5.dylib.p/as-video.c.o -Wl,-dead_strip_dylibs -Wl,-headerpad_max_install_names -shared -install_name @rpath/libappstream.5.dylib -compatibility_version 5 -current_version 5 /nix/store/02ir08slrmc29zk4jjhzw6ljiyj9f54x-glib-2.86.3/lib/libglib-2.0.dylib /nix/store/02ir08slrmc29zk4jjhzw6ljiyj9f54x-glib-2.86.3/lib/libgobject-2.0.dylib /nix/store/12mp5fb651ivly10ka3xiz0098fzfp4c-curl-8.19.0/lib/libcurl.dylib /nix/store/ysakxr6kpryrdr77sriim9rdc8593jiy-libxmlb-0.3.25-lib/lib/libxmlb.dylib /nix/store/02ir08slrmc29zk4jjhzw6ljiyj9f54x-glib-2.86.3/lib/libgio-2.0.dylib /nix/store/1ij1f33zqwsbhrkpag7d0yz04p64m2fl-libxml2-2.15.1/lib/libxml2.dylib -lpthread none required /nix/store/x6ydkq537i0hybhn5sqxj4988fsw8fpq-libfyaml-0.9.6/lib/libfyaml.dylib /nix/store/ff0aj2pp85sl42xvb2w59ynbk1330ygp-zstd-1.5.7/lib/libzstd.dylib -lstemmer
clang: error: no such file or directory: 'none'
clang: error: no such file or directory: 'required'
```
