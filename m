From: "phlmn" <phlmn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Build failure: python313Packages.pillow-jpls
Date: Tue, 03 Nov 2026 18:22:32 +0000
Message-ID: <582776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/582776
X-GitHub-Login: phlmn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### Nixpkgs version

- Stable (26.05)

### Steps to reproduce

- `nix-build '<nixpkgs>' --attr python313Packages.pillow-jpls`

### Can Hydra reproduce this build failure?

Yes, Hydra can reproduce this build failure.

### Link to Hydra build job

https://hydra.nixos.org/build/351189263

### Relevant log output
```console
pytest flags: -m pytest
============================= test session starts ==============================
platform linux -- Python 3.13.17, pytest-9.0.3, pluggy-1.6.0
rootdir: /build/source
configfile: pyproject.toml
collected 31 items                                                             

test/test_conformance.py ....................                            [ 64%]
test/test_image_formats.py ........FF                                    [ 96%]
test/test_profile.py s                                                   [100%]

=================================== FAILURES ===================================
____ test_encode_with_spiff_header[shape7-16-65535-uint16-I;16-colorspace7] ____

shape = (52, 13), bits = 16, maxval = 65535, dtype = <class 'numpy.uint16'>
mode = 'I;16', colorspace = <SpiffColorSpace.Grayscale: 8>

    @pytest.mark.parametrize("shape, bits, maxval, dtype, mode, colorspace",[
        ((42, 23), 8, 255, np.uint8, "L", SpiffColorSpace.Grayscale),
        ((18, 6), 8, 255, np.uint8, "P", SpiffColorSpace.Grayscale),
        ((8, 7, 3), 8, 255, np.uint8, "RGB", SpiffColorSpace.Rgb),
        ((365, 7, 4), 8, 255, np.uint8, "RGBA", SpiffColorSpace.Rgb),
        ((12, 47, 3), 8, 255, np.uint8, "LAB", SpiffColorSpace.CieLab),
        ((12, 507, 4), 8, 255, np.uint8, "CMYK", SpiffColorSpace.Cmyk),
        ((19, 87, 3), 8, 255, np.uint8, "YCbCr", SpiffColorSpace.YCbCrItuBt601Video),
        ((52, 13), 16, 65535, np.uint16, "I;16", SpiffColorSpace.Grayscale),
        ((3, 4), 12, 4095, np.uint16, "I;16", SpiffColorSpace.Grayscale)
    ])
    def test_encode_with_spiff_header(shape, bits, maxval, dtype, mode, colorspace):
        width = shape[1]
        height = shape[0]
        component_count = 1 if len(shape) == 2 else shape[-1]
        data = _rng.integers(maxval + 1, size=shape, dtype=dtype)
    
        buffer = BytesIO()
>       Image.fromarray(data, mode).save(buffer, format="JPEG-LS", bits_per_sample=bits)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^

test/test_image_formats.py:48: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

obj = array([[52375, 49502, 47292, 49968, 23533,  3663, 53615, 61533, 44494,
        60382, 41517, 19007, 29102],
       [23...    [ 1631, 22477, 37392, 14496, 63654, 37971,   780, 46372, 20722,
        36134, 40729, 51962, 62093]], dtype=uint16)
mode = 'I;16'

    def fromarray(obj: SupportsArrayInterface, mode: str | None = None) -> Image:
        """
        Creates an image memory from an object exporting the array interface
        (using the buffer protocol)::
    
          from PIL import Image
          import numpy as np
          a = np.zeros((5, 5))
          im = Image.fromarray(a)
    
        If ``obj`` is not contiguous, then the ``tobytes`` method is called
        and :py:func:`~PIL.Image.frombuffer` is used.
    
        In the case of NumPy, be aware that Pillow modes do not always correspond
        to NumPy dtypes. Pillow modes only offer 1-bit pixels, 8-bit pixels,
        32-bit signed integer pixels, and 32-bit floating point pixels.
    
        Pillow images can also be converted to arrays::
    
          from PIL import Image
          import numpy as np
          im = Image.open("hopper.jpg")
          a = np.asarray(im)
    
        When converting Pillow images to arrays however, only pixel values are
        transferred. This means that P and PA mode images will lose their palette.
    
        :param obj: Object with array interface
        :param mode: Optional mode to use when reading ``obj``. Since pixel values do not
          contain information about palettes or color spaces, this can be used to place
          grayscale L mode data within a P mode image, or read RGB data as YCbCr for
          example.
    
          See: :ref:`concept-modes` for general information about modes.
        :returns: An image object.
    
        .. versionadded:: 1.1.6
        """
        arr = obj.__array_interface__
        shape = arr["shape"]
        ndim = len(shape)
        strides = arr.get("strides", None)
        try:
            typekey = (1, 1) + shape[2:], arr["typestr"]
        except KeyError as e:
            if mode is not None:
                typekey = None
                color_modes: list[str] = []
            else:
                msg = "Cannot handle this data type"
                raise TypeError(msg) from e
        if typekey is not None:
            try:
                typemode, rawmode, color_modes = _fromarray_typemap[typekey]
            except KeyError as e:
                typekey_shape, typestr = typekey
                msg = f"Cannot handle this data type: {typekey_shape}, {typestr}"
                raise TypeError(msg) from e
        if mode is not None:
            if mode != typemode and mode not in color_modes:
                msg = "Invalid mode for data type"
>               raise ValueError(msg)
E               ValueError: Invalid mode for data type

/nix/store/rl26wd4qavd0xqk461dz2gsza8r6aiyk-python3.13-pillow-13.0.0/lib/python3.13/site-packages/PIL/Image.py:3451: ValueError
____ test_encode_with_spiff_header[shape8-12-4095-uint16-I;16-colorspace8] _____

shape = (3, 4), bits = 12, maxval = 4095, dtype = <class 'numpy.uint16'>
mode = 'I;16', colorspace = <SpiffColorSpace.Grayscale: 8>

    @pytest.mark.parametrize("shape, bits, maxval, dtype, mode, colorspace",[
        ((42, 23), 8, 255, np.uint8, "L", SpiffColorSpace.Grayscale),
        ((18, 6), 8, 255, np.uint8, "P", SpiffColorSpace.Grayscale),
        ((8, 7, 3), 8, 255, np.uint8, "RGB", SpiffColorSpace.Rgb),
        ((365, 7, 4), 8, 255, np.uint8, "RGBA", SpiffColorSpace.Rgb),
        ((12, 47, 3), 8, 255, np.uint8, "LAB", SpiffColorSpace.CieLab),
        ((12, 507, 4), 8, 255, np.uint8, "CMYK", SpiffColorSpace.Cmyk),
        ((19, 87, 3), 8, 255, np.uint8, "YCbCr", SpiffColorSpace.YCbCrItuBt601Video),
        ((52, 13), 16, 65535, np.uint16, "I;16", SpiffColorSpace.Grayscale),
        ((3, 4), 12, 4095, np.uint16, "I;16", SpiffColorSpace.Grayscale)
    ])
    def test_encode_with_spiff_header(shape, bits, maxval, dtype, mode, colorspace):
        width = shape[1]
        height = shape[0]
        component_count = 1 if len(shape) == 2 else shape[-1]
        data = _rng.integers(maxval + 1, size=shape, dtype=dtype)
    
        buffer = BytesIO()
>       Image.fromarray(data, mode).save(buffer, format="JPEG-LS", bits_per_sample=bits)
        ^^^^^^^^^^^^^^^^^^^^^^^^^^^

test/test_image_formats.py:48: 
_ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ _ 

obj = array([[3754,  976,   88, 3549],
       [2321, 1371,  992,  681],
       [1610, 2725, 3935, 2654]], dtype=uint16)
mode = 'I;16'

    def fromarray(obj: SupportsArrayInterface, mode: str | None = None) -> Image:
        """
        Creates an image memory from an object exporting the array interface
        (using the buffer protocol)::
    
          from PIL import Image
          import numpy as np
          a = np.zeros((5, 5))
          im = Image.fromarray(a)
    
        If ``obj`` is not contiguous, then the ``tobytes`` method is called
        and :py:func:`~PIL.Image.frombuffer` is used.
    
        In the case of NumPy, be aware that Pillow modes do not always correspond
        to NumPy dtypes. Pillow modes only offer 1-bit pixels, 8-bit pixels,
        32-bit signed integer pixels, and 32-bit floating point pixels.
    
        Pillow images can also be converted to arrays::
    
          from PIL import Image
          import numpy as np
          im = Image.open("hopper.jpg")
          a = np.asarray(im)
    
        When converting Pillow images to arrays however, only pixel values are
        transferred. This means that P and PA mode images will lose their palette.
    
        :param obj: Object with array interface
        :param mode: Optional mode to use when reading ``obj``. Since pixel values do not
          contain information about palettes or color spaces, this can be used to place
          grayscale L mode data within a P mode image, or read RGB data as YCbCr for
          example.
    
          See: :ref:`concept-modes` for general information about modes.
        :returns: An image object.
    
        .. versionadded:: 1.1.6
        """
        arr = obj.__array_interface__
        shape = arr["shape"]
        ndim = len(shape)
        strides = arr.get("strides", None)
        try:
            typekey = (1, 1) + shape[2:], arr["typestr"]
        except KeyError as e:
            if mode is not None:
                typekey = None
                color_modes: list[str] = []
            else:
                msg = "Cannot handle this data type"
                raise TypeError(msg) from e
        if typekey is not None:
            try:
                typemode, rawmode, color_modes = _fromarray_typemap[typekey]
            except KeyError as e:
                typekey_shape, typestr = typekey
                msg = f"Cannot handle this data type: {typekey_shape}, {typestr}"
                raise TypeError(msg) from e
        if mode is not None:
            if mode != typemode and mode not in color_modes:
                msg = "Invalid mode for data type"
>               raise ValueError(msg)
E               ValueError: Invalid mode for data type

/nix/store/rl26wd4qavd0xqk461dz2gsza8r6aiyk-python3.13-pillow-13.0.0/lib/python3.13/site-packages/PIL/Image.py:3451: ValueError
=============================== warnings summary ===============================
test/test_image_formats.py::test_bilevel_image
  /nix/store/v9vc2d4c4cj1vy3pwmnlgzjwggv2vlrj-python3.13-pillow-jpls-1.3.2/lib/python3.13/site-packages/pillow_jpls/jpls_image_encoder.py:69: DeprecationWarning: Image.Image.getdata is deprecated and will be removed in Pillow 14 (2027-10-15). Use get_flattened_data instead.
    data = bytes(image.getdata())

-- Docs: https://docs.pytest.org/en/stable/how-to/capture-warnings.html
=========================== short test summary info ============================
FAILED test/test_image_formats.py::test_encode_with_spiff_header[shape7-16-65535-uint16-I;16-colorspace7] - ValueError: Invalid mode for data type
FAILED test/test_image_formats.py::test_encode_with_spiff_header[shape8-12-4095-uint16-I;16-colorspace8] - ValueError: Invalid mode for data type
============== 2 failed, 28 passed, 1 skipped, 1 warning in 0.38s ==============
```
### Additional context

I guess this is due to pillow having been bumped to v13 (https://github.com/NixOS/nixpkgs/pull/576110, https://github.com/NixOS/nixpkgs/issues/577726).

Also breaks `copyparty-most` which depends on `pillow-jpls`.

### System metadata

 - system: `"x86_64-linux"`
 - host os: `Linux 6.18.57, NixOS, 26.05 (Yarara), 26.05.12707.718f670e8453`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.35.3`
 - channels(root): `"nixos-26.05"`
 - nixpkgs: `/nix/store/9k1pca6lb6pjz4lr5ssaq754zvr1vlsd-nixos-26.05/nixos`

### Notify maintainers

@bcdarwin

---

**Note for maintainers:** Please tag this issue in your pull request description. (i.e. `Resolves #ISSUE`.)

### I assert that this issue is relevant for Nixpkgs

- [x] I assert that this is a bug and not a support request.
- [x] I assert that this is not a [duplicate of an existing issue](https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+label%3A%220.kind%3A+build+failure%22).
- [x] I assert that I have read the [NixOS Code of Conduct](https://github.com/NixOS/.github/blob/master/CODE_OF_CONDUCT.md) and agree to abide by it.
- [x] I assert that I have read the [automation/AI policy](https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy) and that this issue report complies with it.

### Is this issue important to you?

Add a :+1: [reaction] to [issues you find important].

[reaction]: https://github.blog/2016-03-10-add-reactions-to-pull-requests-issues-and-comments/
[issues you find important]: https://github.com/NixOS/nixpkgs/issues?q=is%3Aissue+is%3Aopen+sort%3Areactions-%2B1-desc

---
GitHub: https://github.com/NixOS/nixpkgs/issues/582776
