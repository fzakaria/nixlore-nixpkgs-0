From: "ryan4yin" <ryan4yin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] openvino-intel-npu-compiler: init at 2026.38-rc1
Date: Fri, 30 Oct 2026 12:05:33 +0000
Message-ID: <570230.rc4423412132@nixpkgs.nixlore.dev>
In-Reply-To: <570230.rc4404162281@nixpkgs.nixlore.dev>
References: <570230@nixpkgs.nixlore.dev> <570230.rc4404162281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/570230#discussion_r4423412132
X-GitHub-Login: ryan4yin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix b/pkgs/by-name/op/openvino-intel-npu-compiler/package.nix
> @@ -0,0 +1,135 @@
> [...]
> +    tag = "npu_ud_2026_38_rc1";
> +    fetchLFS = true;
> +    fetchSubmodules = true;
> +    hash = "sha256-rXUysfCLKc3VKavc3lG8BZtWLgvQVPTI/QP11Xk8F/Y=";
> +  };
> +
> +  # Pinned to the OpenVINO revision in validation/openvino_config.json, which
> +  # upstream validates against, so it is fetched separately from openvino's source.

No. I tried building against `openvino.src` (2026.4.0) and it fails to compile. npu_compiler subclasses `ov::util::XmlDeserializer`, whose constructor and `make_visitor()` switched from `std::shared_ptr<ov::AlignedBuffer>` to `std::shared_ptr<ov::util::WeightsProvider>` in openvinotoolkit/openvino#35457, after the pinned `d8047fb`:
```
/build/source/src/vpux_compiler/include/vpux/compiler/frontend/xml_deserializer.hpp:73:48: error: 'std::unique_ptr<ov::util::XmlDeserializer> vpux::XmlDeserializer::make_visitor(const pugi::xml_node&, const std::shared_ptr<ov::AlignedBuffer>&, …) const' marked 'override', but does not override
/build/source/src/vpux_compiler/src/frontend/xml_deserializer.cpp:213:90: error: no matching function for call to 'ov::util::XmlDeserializer::XmlDeserializer(const pugi::xml_node&, const std::shared_ptr<ov::AlignedBuffer>&, …)'
    • candidate 1: 'ov::util::XmlDeserializer::XmlDeserializer(const pugi::xml_node&, const std::shared_ptr<ov::util::WeightsProvider>&, …)'
```
So it has to use the revision from `validation/openvino_config.json`. I've noted this in the comment above `openvinoSrc`.
