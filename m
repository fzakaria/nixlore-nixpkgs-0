From: "niklaskorz" <niklaskorz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] livekit-libwebrtc: link with lld on darwin, fix compiler warnings
Date: Thu, 09 Jul 2026 08:40:20 +0000
Message-ID: <539857.c4923224761@nixpkgs.nixlore.dev>
In-Reply-To: <539857@nixpkgs.nixlore.dev>
References: <539857@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/539857#issuecomment-4923224761
X-GitHub-Login: niklaskorz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`install_name_tool` issue was fixable through a GN flag: `extra_ldflags="-Wl,-headerpad_max_install_names"`

Now it fails in `postBuild` inside the generate third party licenses script:
```
     > Traceback (most recent call last):
       >   File "/nix/var/nix/b/0jp1w5xxyc5p6r95cry81pji4b/src/out/Release/../../tools_webrtc/libs/generate_licenses.py", line 293, in <module>
       >     sys.exit(main())
       >              ~~~~^^
       >   File "/nix/var/nix/b/0jp1w5xxyc5p6r95cry81pji4b/src/out/Release/../../tools_webrtc/libs/generate_licenses.py", line 289, in main
       >     builder.generate_license_text(args.output_dir)
       >     ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^
       >   File "/nix/var/nix/b/0jp1w5xxyc5p6r95cry81pji4b/src/out/Release/../../tools_webrtc/libs/generate_licenses.py", line 227, in generate_license_text
       >     third_party_libs |= self._get_third_party_libraries(
       >                         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~^
       >         buildfile, target)
       >         ^^^^^^^^^^^^^^^^^^
       >   File "/nix/var/nix/b/0jp1w5xxyc5p6r95cry81pji4b/src/out/Release/../../tools_webrtc/libs/generate_licenses.py", line 213, in _get_third_party_libraries
       >     output = json.loads(LicenseBuilder._run_gn(buildfile_dir, target))
       >   File "/nix/store/ly4a76q8l563vhxxxcw56xh1i4kjv5db-python3-3.14.6-env/lib/python3.14/json/__init__.py", line 352, in loads
       >     return _default_decoder.decode(s)
       >            ~~~~~~~~~~~~~~~~~~~~~~~^^^
       >   File "/nix/store/ly4a76q8l563vhxxxcw56xh1i4kjv5db-python3-3.14.6-env/lib/python3.14/json/decoder.py", line 345, in decode
       >     obj, end = self.raw_decode(s, idx=_w(s, 0).end())
       >                ~~~~~~~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^
       >   File "/nix/store/ly4a76q8l563vhxxxcw56xh1i4kjv5db-python3-3.14.6-env/lib/python3.14/json/decoder.py", line 363, in raw_decode
       >     raise JSONDecodeError("Expecting value", s, err.value) from None
       > json.decoder.JSONDecodeError: Expecting value: line 1 column 1 (char 0)
```
There is a patch that fixes exactly this but it doesn't apply conflict-free to our version of webrtc:

https://github.com/livekit/rust-sdks/blob/71e3a03e53205b65c6ca04f21339a58fc1a40eae/webrtc-sys/libwebrtc/patches/fix_license_json_parsing.patch

This is what the affected function looks like in our source tree:
```py
def _get_third_party_libraries(self, buildfile_dir, target):
    output = json.loads(LicenseBuilder._run_gn(buildfile_dir, target))
    libraries = set()
    for described_target in list(output.values()):
        third_party_libs = (self._parse_library(dep)
                            for dep in described_target['deps'])
        libraries |= set(lib for lib in third_party_libs if lib)
    return libraries
```
Edit: `extra_ldflags` doesn't actually exist on webrtc although a Github search suggested it exists on other GN projects, and that is what's breaking the parsing too, because of a GN warning 😅
