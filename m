From: "magicquark" <magicquark@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: [PATCH 0/1] amf-headers: update broken hash
Date: Thu, 05 Nov 2026 02:23:12 +0000
Message-ID: <583431@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/583431
X-GitHub-Login: magicquark
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

### `amf-headers`: update broken hash

A user on Discourse reported an issue building from source a closure that included `amf-headers`, reporting it as an issue here https://github.com/NixOS/nixpkgs/issues/581100.

#### Diagnosis
The upstream `amf-headers`, [tag (v1.5.3)](https://github.com/GPUOpen-LibrariesAndSDKs/AMF/commit/57ee0cfb0e1a08d9041f77435653794c1b012be0) was pushed on October 16, but Nixpkgs [updated](https://github.com/NixOS/nixpkgs/commit/bcf51f24605af50554cb4da3fc5a26a57d3bbb2a) to that tag on September 29. This indicates that the tag has been force-pushed.

[Hydra](https://hydra.nixos.org/build/348651667/step/1/log) has the original source used, which can be obtained with the following command:
``` bash
nix copy --from https://cache.nixos.org /nix/store/91rqhn5vazjcnck4jqjnvwcn94alyzik-source
```
By checking out the same tag (v1.5.3) today from [GitHub](https://github.com/GPUOpen-LibrariesAndSDKs/AMF), and diffing the source, it is apparent that the source code has changed.

Results of Diff
```diff
diff -r hydra-source/91rqhn5vazjcnck4jqjnvwcn94alyzik-source/amf/public/include/components/AMFXInput.h AMF/amf/public/include/components/AMFXInput.h
119a120
>
121d121
< #endif
122a123,160
> #else
>     //----------------------------------------------------------------------------------------------
>     typedef struct AMFXInputCallback AMFXInputCallback;
>
>     typedef struct AMFXInputCallbackVtbl
>     {
>         void (AMF_STD_CALL *OnHaptic)(AMFXInputCallback* pThis, amf_int32 id, const AMFXInputHaptic* pHaptic);
>     } AMFXInputCallbackVtbl;
>
>     struct AMFXInputCallback
>     {
>         const AMFXInputCallbackVtbl *pVtbl;
>     };
>     //----------------------------------------------------------------------------------------------
>     AMF_DECLARE_IID(AMFXInputController, 0xbcaaaf0e, 0x6766, 0x46ac, 0xb1, 0xf1, 0x31, 0x5d, 0xca, 0x71, 0xe3, 0x4d)
>     typedef struct AMFXInputController AMFXInputController;
>
>     typedef struct AMFXInputControllerVtbl
>     {
>         // AMFInterface interface
>         amf_long        (AMF_STD_CALL *Acquire)(AMFXInputController* pThis);
>         amf_long        (AMF_STD_CALL *Release)(AMFXInputController* pThis);
>         AMF_RESULT      (AMF_STD_CALL *QueryInterface)(AMFXInputController* pThis, const struct AMFGuid* interfaceID, void** ppInterface);
>
>         // AMFXInputController interface
>         amf_int32       (AMF_STD_CALL *GetControllerID)(AMFXInputController* pThis);
>         AMF_RESULT      (AMF_STD_CALL *SetCallback)(AMFXInputController* pThis, AMFXInputCallback* pCallback);
>
>         AMF_RESULT      (AMF_STD_CALL *SetState)(AMFXInputController* pThis, const AMFXInputState* pState);
>         AMF_RESULT      (AMF_STD_CALL *GetState)(AMFXInputController* pThis, AMFXInputState* pState);
>         AMF_RESULT      (AMF_STD_CALL *Terminate)(AMFXInputController* pThis);
>
>     } AMFXInputControllerVtbl;
>
>     struct AMFXInputController
>     {
>         const AMFXInputControllerVtbl *pVtbl;
>     };
125c163,164
< }
---
>     }
> #endif
diff -r hydra-source/91rqhn5vazjcnck4jqjnvwcn94alyzik-source/amf/public/include/components/Capture.h AMF/amf/public/include/components/Capture.h
105a106,113
>         // The AMF runtime is compiled with MSVC on Windows. MSVC places overloaded virtual methods into the vtable in reverse declaration order.
>         // Therefore, on Windows, the order of these function pointers must be reversed to reflect the vtable layout of their corresponding methods in the AMF runtime.
>         // On Linux, in the AMF runtime, overloaded virtual methods are placed into the vtable in the order of declaration.
>         // Therefore, on Linux, these function pointers do not have their order reversed.
> #if defined(_WIN32)
>         AMF_RESULT          (AMF_STD_CALL *GetPropertyInfo)(AMFCaptureDevice* pThis, const wchar_t* name, const AMFPropertyInfo** ppInfo);
>         AMF_RESULT          (AMF_STD_CALL *GetPropertyInfoAt)(AMFCaptureDevice* pThis, amf_size index, const AMFPropertyInfo** ppInfo);
> #else
107a116
> #endif
diff -r hydra-source/91rqhn5vazjcnck4jqjnvwcn94alyzik-source/amf/public/include/components/ColorSpace.h AMF/amf/public/include/components/ColorSpace.h
171c171
< // these properties can be set on input or outout surface
---
> // these properties can be set on input or output surface
175,178c175,179
< #define AMF_VIDEO_COLOR_TRANSFER_CHARACTERISTIC         L"ColorTransferChar"    // amf_int64(AMF_COLOR_TRANSFER_CHARACTERISTIC_ENUM); default = AMF_COLOR_TRANSFER_CHARACTERISTIC_UNDEFINED, ISO/IEC 23001-8_2013 Section 7.2 See ColorSpace.h for enum
< #define AMF_VIDEO_COLOR_PRIMARIES                       L"ColorPrimaries"       // amf_int64(AMF_COLOR_PRIMARIES_ENUM); default = AMF_COLOR_PRIMARIES_UNDEFINED, ISO/IEC 23001-8_2013 Section 7.1 See ColorSpace.h for enum
< #define AMF_VIDEO_COLOR_RANGE                           L"ColorRange"           // amf_int64(AMF_COLOR_RANGE_ENUM) default = AMF_COLOR_RANGE_UNDEFINED
< #define AMF_VIDEO_COLOR_HDR_METADATA                    L"HdrMetadata"          // AMFBuffer containing AMFHDRMetadata; default NULL
---
> #define AMF_VIDEO_COLOR_TRANSFER_CHARACTERISTIC         L"ColorTransferChar" // amf_int64(AMF_COLOR_TRANSFER_CHARACTERISTIC_ENUM); default = AMF_COLOR_TRANSFER_CHARACTERISTIC_UNDEFINED, ISO/IEC 23001-8_2013 Section 7.2 See ColorSpace.h for enum
> #define AMF_VIDEO_COLOR_PRIMARIES                       L"ColorPrimaries"    // amf_int64(AMF_COLOR_PRIMARIES_ENUM); default = AMF_COLOR_PRIMARIES_UNDEFINED, ISO/IEC 23001-8_2013 Section 7.1 See ColorSpace.h for enum
> #define AMF_VIDEO_COLOR_MATRIX_COEFF                    L"ColorMatrixCoeff"  // amf_int64(AMF_COLOR_MATRIX_COEFFICIENTS_ENUM); default = AMF_COLOR_MATRIX_COEFF_UNKNOWN
> #define AMF_VIDEO_COLOR_RANGE                           L"ColorRange"        // amf_int64(AMF_COLOR_RANGE_ENUM) default = AMF_COLOR_RANGE_UNDEFINED
> #define AMF_VIDEO_COLOR_HDR_METADATA                    L"HdrMetadata"       // AMFBuffer containing AMFHDRMetadata; default NULL
diff -r hydra-source/91rqhn5vazjcnck4jqjnvwcn94alyzik-source/amf/public/include/components/Component.h AMF/amf/public/include/components/Component.h
164d163
<
165a165,172
>         // The AMF runtime is compiled with MSVC on Windows. MSVC places overloaded virtual methods into the vtable in reverse declaration order.
>         // Therefore, on Windows, the order of these function pointers must be reversed to reflect the vtable layout of their corresponding methods in the AMF runtime.
>         // On Linux, in the AMF runtime, overloaded virtual methods are placed into the vtable in the order of declaration.
>         // Therefore, on Linux, these function pointers do not have their order reversed.
> #if defined(_WIN32)
>         AMF_RESULT          (AMF_STD_CALL *GetPropertyInfo)(AMFComponent* pThis, const wchar_t* name, const AMFPropertyInfo** ppInfo);
>         AMF_RESULT          (AMF_STD_CALL *GetPropertyInfoAt)(AMFComponent* pThis, amf_size index, const AMFPropertyInfo** ppInfo);
> #else
167a175
> #endif
171d178
<
232d238
<
233a240,247
>         // The AMF runtime is compiled with MSVC on Windows. MSVC places overloaded virtual methods into the vtable in reverse declaration order.
>         // Therefore, on Windows, the order of these function pointers must be reversed to reflect the vtable layout of their corresponding methods in the AMF runtime.
>         // On Linux, in the AMF runtime, overloaded virtual methods are placed into the vtable in the order of declaration.
>         // Therefore, on Linux, these function pointers do not have their order reversed.
> #if defined(_WIN32)
>         AMF_RESULT          (AMF_STD_CALL *GetPropertyInfo)(AMFInput* pThis, const wchar_t* name, const AMFPropertyInfo** ppInfo);
>         AMF_RESULT          (AMF_STD_CALL *GetPropertyInfoAt)(AMFInput* pThis, amf_size index, const AMFPropertyInfo** ppInfo);
> #else
235a250
> #endif
288d302
<
289a304,311
>         // The AMF runtime is compiled with MSVC on Windows. MSVC places overloaded virtual methods into the vtable in reverse declaration order.
>         // Therefore, on Windows, the order of these function pointers must be reversed to reflect the vtable layout of their corresponding methods in the AMF runtime.
>         // On Linux, in the AMF runtime, overloaded virtual methods are placed into the vtable in the order of declaration.
>         // Therefore, on Linux, these function pointers do not have their order reversed.
> #if defined(_WIN32)
>         AMF_RESULT          (AMF_STD_CALL *GetPropertyInfo)(AMFOutput* pThis, const wchar_t* name, const AMFPropertyInfo** ppInfo);
>         AMF_RESULT          (AMF_STD_CALL *GetPropertyInfoAt)(AMFOutput* pThis, amf_size index, const AMFPropertyInfo** ppInfo);
> #else
291a314
> #endif
349d371
<
350a373,380
>         // The AMF runtime is compiled with MSVC on Windows. MSVC places overloaded virtual methods into the vtable in reverse declaration order.
>         // Therefore, on Windows, the order of these function pointers must be reversed to reflect the vtable layout of their corresponding methods in the AMF runtime.
>         // On Linux, in the AMF runtime, overloaded virtual methods are placed into the vtable in the order of declaration.
>         // Therefore, on Linux, these function pointers do not have their order reversed.
> #if defined(_WIN32)
>         AMF_RESULT          (AMF_STD_CALL *GetPropertyInfo)(AMFComponentEx* pThis, const wchar_t* name, const AMFPropertyInfo** ppInfo);
>         AMF_RESULT          (AMF_STD_CALL *GetPropertyInfoAt)(AMFComponentEx* pThis, amf_size index, const AMFPropertyInfo** ppInfo);
> #else
352a383
> #endif
356d386
<
372d401
<
401c430
< typedef enum AMF_STREAM_CODEC_ID_ENUM     // matched codecs from VideoDecoxcderUVD.h
---
> typedef enum AMF_STREAM_CODEC_ID_ENUM     // matched codecs from VideoDecoderUVD.h
432a462
> #define AMF_STREAM_VIDEO_ROTATION           L"VideoRotation"        // amf_int64(AMF_VIDEO_CONVERTER_ROTATE_ENUM); default = AMF_VIDEO_CONVERTER_ROTATE_NONE;
diff -r hydra-source/91rqhn5vazjcnck4jqjnvwcn94alyzik-source/amf/public/include/components/DisplayCapture.h AMF/amf/public/include/components/DisplayCapture.h
79a80
> #define AMF_DISPLAYCAPTURE_EMBED_CURSOR             L"EmbedCursor"              // amf_bool, default = false, embed cursor into output AMF surface
diff -r hydra-source/91rqhn5vazjcnck4jqjnvwcn94alyzik-source/amf/public/include/components/VideoConverter.h AMF/amf/public/include/components/VideoConverter.h
63c63,77
<
---
> typedef enum AMF_VIDEO_CONVERTER_ROTATE_ENUM
> {
>     AMF_VIDEO_CONVERTER_ROTATE_NONE = 0,
>     AMF_VIDEO_CONVERTER_ROTATE_90   = 1,
>     AMF_VIDEO_CONVERTER_ROTATE_180  = 2,
>     AMF_VIDEO_CONVERTER_ROTATE_270  = 3
> } AMF_VIDEO_CONVERTER_ROTATE_ENUM;
>
> // ACCELERATION_TYPE selection
> enum AMF_VIDEO_CONVERTER_ACCELERATION_ENUM
> {
>     AMF_VIDEO_CONVERTER_ACCELERATION_DEFAULT = 0,        // Auto-select
>     AMF_VIDEO_CONVERTER_ACCELERATION_COMPUTE = 1,        // Compute path
>     AMF_VIDEO_CONVERTER_ACCELERATION_VPE_PREFERRED = 2,  // Use VPE with fallback to compute if VPE unavailable or unsupported configuration
> };
71,72c85,86
< #define AMF_VIDEO_CONVERTER_SCALE                           L"ScaleType"            // amf_int64(AMF_VIDEO_CONVERTER_SCALE_ENUM); default = AMF_VIDEO_CONVERTER_SCALE_BILINEAR
< #define AMF_VIDEO_CONVERTER_FORCE_OUTPUT_SURFACE_SIZE       L"ForceOutputSurfaceSize" // bool (default=false) Force output size from output surface
---
> #define AMF_VIDEO_CONVERTER_SCALE                           L"ScaleType"                // amf_int64(AMF_VIDEO_CONVERTER_SCALE_ENUM); default = AMF_VIDEO_CONVERTER_SCALE_BILINEAR
> #define AMF_VIDEO_CONVERTER_FORCE_OUTPUT_SURFACE_SIZE       L"ForceOutputSurfaceSize"   // bool (default=false) Force output size from output surface
77a92,93
> #define AMF_VIDEO_CONVERTER_ROTATE                          L"Rotate"                   // amf_int64(AMF_VIDEO_CONVERTER_ROTATE_ENUM); default = AMF_VIDEO_CONVERTER_ROTATE_NONE; Apply clockwise rotation in 90-degree steps as specified by enum
>
94,104c110,122
< #define AMF_VIDEO_CONVERTER_INPUT_TRANSFER_CHARACTERISTIC   L"InputTransferChar"    // amf_int64(AMF_COLOR_TRANSFER_CHARACTERISTIC_ENUM); default = AMF_COLOR_TRANSFER_CHARACTERISTIC_UNDEFINED, ISO/IEC 23001-8_2013   7.2 See ColorSpace.h for enum
< #define AMF_VIDEO_CONVERTER_INPUT_COLOR_PRIMARIES           L"InputColorPrimaries"  // amf_int64(AMF_COLOR_PRIMARIES_ENUM); default = AMF_COLOR_PRIMARIES_UNDEFINED, ISO/IEC 23001-8_2013   7.1 See ColorSpace.h for enum
< #define AMF_VIDEO_CONVERTER_INPUT_COLOR_RANGE               L"InputColorRange"      // amf_int64(AMF_COLOR_RANGE_ENUM) default = AMF_COLOR_RANGE_UNDEFINED
< #define AMF_VIDEO_CONVERTER_INPUT_HDR_METADATA              L"InputHdrMetadata"     // AMFBuffer containing AMFHDRMetadata; default NULL
< #define AMF_VIDEO_CONVERTER_INPUT_TONEMAPPING               L"InputTonemapping"   // amf_int64(AMF_VIDEO_CONVERTER_TONEMAPPING_ENUM) default = AMF_VIDEO_CONVERTER_TONEMAPPING_UNDEFINED
<
< #define AMF_VIDEO_CONVERTER_OUTPUT_TRANSFER_CHARACTERISTIC  L"OutputTransferChar"   // amf_int64(AMF_COLOR_TRANSFER_CHARACTERISTIC_ENUM); default = AMF_COLOR_TRANSFER_CHARACTERISTIC_UNDEFINED, ISO/IEC 23001-8_2013   7.2 See ColorSpace.h for enum
< #define AMF_VIDEO_CONVERTER_OUTPUT_COLOR_PRIMARIES          L"OutputColorPrimaries" // amf_int64(AMF_COLOR_PRIMARIES_ENUM); default = AMF_COLOR_PRIMARIES_UNDEFINED, ISO/IEC 23001-8_2013   7.1 See ColorSpace.h for enum
< #define AMF_VIDEO_CONVERTER_OUTPUT_COLOR_RANGE              L"OutputColorRange"     // amf_int64(AMF_COLOR_RANGE_ENUM) default = AMF_COLOR_RANGE_UNDEFINED
< #define AMF_VIDEO_CONVERTER_OUTPUT_HDR_METADATA             L"OutputHdrMetadata"    // AMFBuffer containing AMFHDRMetadata; default NULL
< #define AMF_VIDEO_CONVERTER_OUTPUT_TONEMAPPING              L"OutputTonemapping"  // amf_int64(AMF_VIDEO_CONVERTER_TONEMAPPING_ENUM) DEPRECATED - use AMF_VIDEO_CONVERTER_INPUT_TONEMAPPING
---
> #define AMF_VIDEO_CONVERTER_INPUT_TRANSFER_CHARACTERISTIC  L"InputTransferChar"        // amf_int64(AMF_COLOR_TRANSFER_CHARACTERISTIC_ENUM); default = AMF_COLOR_TRANSFER_CHARACTERISTIC_UNDEFINED, ISO/IEC 23001-8_2013   7.2 See ColorSpace.h for enum
> #define AMF_VIDEO_CONVERTER_INPUT_COLOR_PRIMARIES          L"InputColorPrimaries"      // amf_int64(AMF_COLOR_PRIMARIES_ENUM); default = AMF_COLOR_PRIMARIES_UNDEFINED, ISO/IEC 23001-8_2013   7.1 See ColorSpace.h for enum
> #define AMF_VIDEO_CONVERTER_INPUT_COLOR_MATRIX_COEFF       L"InputColorMatrixCoeff"    // amf_int64(AMF_COLOR_MATRIX_COEFFICIENTS_ENUM); default = AMF_COLOR_MATRIX_COEFF_UNKNOWN
> #define AMF_VIDEO_CONVERTER_INPUT_COLOR_RANGE              L"InputColorRange"          // amf_int64(AMF_COLOR_RANGE_ENUM) default = AMF_COLOR_RANGE_UNDEFINED
> #define AMF_VIDEO_CONVERTER_INPUT_HDR_METADATA             L"InputHdrMetadata"         // AMFBuffer containing AMFHDRMetadata; default NULL
> #define AMF_VIDEO_CONVERTER_INPUT_TONEMAPPING              L"InputTonemapping"         // amf_int64(AMF_VIDEO_CONVERTER_TONEMAPPING_ENUM) default = AMF_VIDEO_CONVERTER_TONEMAPPING_UNDEFINED
>
> #define AMF_VIDEO_CONVERTER_OUTPUT_TRANSFER_CHARACTERISTIC L"OutputTransferChar"       // amf_int64(AMF_COLOR_TRANSFER_CHARACTERISTIC_ENUM); default = AMF_COLOR_TRANSFER_CHARACTERISTIC_UNDEFINED, ISO/IEC 23001-8_2013   7.2 See ColorSpace.h for enum
> #define AMF_VIDEO_CONVERTER_OUTPUT_COLOR_PRIMARIES         L"OutputColorPrimaries"     // amf_int64(AMF_COLOR_PRIMARIES_ENUM); default = AMF_COLOR_PRIMARIES_UNDEFINED, ISO/IEC 23001-8_2013   7.1 See ColorSpace.h for enum
> #define AMF_VIDEO_CONVERTER_OUTPUT_COLOR_MATRIX_COEFF      L"OutputColorMatrixCoeff"   // amf_int64(AMF_COLOR_MATRIX_COEFFICIENTS_ENUM); default = AMF_COLOR_MATRIX_COEFF_UNKNOWN
> #define AMF_VIDEO_CONVERTER_OUTPUT_COLOR_RANGE             L"OutputColorRange"         // amf_int64(AMF_COLOR_RANGE_ENUM) default = AMF_COLOR_RANGE_UNDEFINED
> #define AMF_VIDEO_CONVERTER_OUTPUT_HDR_METADATA            L"OutputHdrMetadata"        // AMFBuffer containing AMFHDRMetadata; default NULL
> #define AMF_VIDEO_CONVERTER_OUTPUT_TONEMAPPING             L"OutputTonemapping"        // amf_int64(AMF_VIDEO_CONVERTER_TONEMAPPING_ENUM) DEPRECATED - use AMF_VIDEO_CONVERTER_INPUT_TONEMAPPING
106c124
< // these properties can be set on input or outout surface See ColorSpace.h
---
> // these properties can be set on input or output surface See ColorSpace.h
120a139,147
> //-------------------------------------------------------------------------------------------------
> // ACCELERATION_TYPE selection
> //-------------------------------------------------------------------------------------------------
> #define AMF_VIDEO_CONVERTER_ACCELERATION_TYPE           L"AccelerationType"      // amf_int64(AMF_VIDEO_CONVERTER_ACCELERATION_ENUM); default = AMF_VIDEO_CONVERTER_ACCELERATION_DEFAULT
>
> // AMF_VIDEO_CONVERTER_ACCELERATION_TYPE can be set on the converter component to select the acceleration type used for conversion.
>
> // Capabilities - exposed in AMFCaps interface
> #define AMF_VIDEO_CONVERTER_CAP_VPE_AVAILABILITY        L"VPEAvailability"       // amf_bool - true if Video Processing Engine is available
diff -r hydra-source/91rqhn5vazjcnck4jqjnvwcn94alyzik-source/amf/public/include/components/VideoDecoderUVD.h AMF/amf/public/include/components/VideoDecoderUVD.h
96a97
> #define AMF_VIDEO_DECODER_COLOR_MATRIX_COEFF            L"ColorMatrixCoeff"     // amf_int64(AMF_COLOR_MATRIX_COEFFICIENTS_ENUM); default = AMF_COLOR_MATRIX_COEFF_UNKNOWN
104c105
< // can be set on output surface if YUV outout or on component to overwrite VUI
---
> // can be set on output surface if YUV output or on component to overwrite VUI
108,110c109,112
< #define AMF_VIDEO_DECODER_OUTPUT_TRANSFER_CHARACTERISTIC        L"OutColorTransferChar"     // amf_int64(AMF_COLOR_TRANSFER_CHARACTERISTIC_ENUM); default = AMF_COLOR_TRANSFER_CHARACTERISTIC_UNDEFINED, ISO/IEC 23001-8_2013   7.2 See VideoDecoderUVD.h for enum
< #define AMF_VIDEO_DECODER_OUTPUT_COLOR_PRIMARIES                L"OutputColorPrimaries"     // amf_int64(AMF_COLOR_PRIMARIES_ENUM); default = AMF_COLOR_PRIMARIES_UNDEFINED, ISO/IEC 23001-8_2013   7.1 See ColorSpace.h for enum
< #define AMF_VIDEO_DECODER_OUTPUT_HDR_METADATA                   L"OutHDRMetadata"           // AMFBuffer containing AMFHDRMetadata; default NULL
---
> #define AMF_VIDEO_DECODER_OUTPUT_TRANSFER_CHARACTERISTIC L"OutColorTransferChar"    // amf_int64(AMF_COLOR_TRANSFER_CHARACTERISTIC_ENUM); default = AMF_COLOR_TRANSFER_CHARACTERISTIC_UNDEFINED, ISO/IEC 23001-8_2013   7.2 See VideoDecoderUVD.h for enum
> #define AMF_VIDEO_DECODER_OUTPUT_COLOR_PRIMARIES         L"OutputColorPrimaries"    // amf_int64(AMF_COLOR_PRIMARIES_ENUM); default = AMF_COLOR_PRIMARIES_UNDEFINED, ISO/IEC 23001-8_2013   7.1 See ColorSpace.h for enum
> #define AMF_VIDEO_DECODER_OUTPUT_COLOR_MATRIX_COEFF      L"OutputColorMatrixCoeff"  // amf_int64(AMF_COLOR_MATRIX_COEFFICIENTS_ENUM); default = AMF_COLOR_MATRIX_COEFF_UNKNOWN,
> #define AMF_VIDEO_DECODER_OUTPUT_HDR_METADATA            L"OutHDRMetadata"          // AMFBuffer containing AMFHDRMetadata; default NULL
112c114
< #define AMF_VIDEO_DECODER_LOW_LATENCY                           L"LowLatencyDecode"         // amf_bool; default = false; true = low latency decode, false = regular decode
---
> #define AMF_VIDEO_DECODER_LOW_LATENCY                    L"LowLatencyDecode"        // amf_bool; default = false; true = low latency decode, false = regular decode
diff -r hydra-source/91rqhn5vazjcnck4jqjnvwcn94alyzik-source/amf/public/include/components/VideoEncoderAV1.h AMF/amf/public/include/components/VideoEncoderAV1.h
196a197
> #define AMF_VIDEO_ENCODER_AV1_MEMORY_TYPE                           L"Av1EngineType"                    // amf_int64(AMF_MEMORY_TYPE); default = AMF_MEMORY_UNKNOWN - auto - forces DX9 or DX11, DX12, Vulkan usage for encoder
diff -r hydra-source/91rqhn5vazjcnck4jqjnvwcn94alyzik-source/amf/public/include/components/VideoEncoderHEVC.h AMF/amf/public/include/components/VideoEncoderHEVC.h
251c251
< #define AMF_VIDEO_ENCODER_HEVC_MEMORY_TYPE                          L"HevcEncoderMemoryType"        // amf_int64(AMF_MEMORY_TYPE) , default is AMF_MEMORY_UNKNOWN, Values : AMF_MEMORY_DX11, AMF_MEMORY_DX9, AMF_MEMORY_UNKNOWN (auto)
---
> #define AMF_VIDEO_ENCODER_HEVC_MEMORY_TYPE							L"HevcEngineType"               // amf_int64(AMF_MEMORY_TYPE); default = AMF_MEMORY_UNKNOWN - auto - forces DX9 or DX11, DX12, Vulkan usage for encoder
diff -r hydra-source/91rqhn5vazjcnck4jqjnvwcn94alyzik-source/amf/public/include/components/VideoEncoderVCE.h AMF/amf/public/include/components/VideoEncoderVCE.h
284c284
< #define AMF_VIDEO_ENCODER_MEMORY_TYPE                           L"EncoderMemoryType"        // amf_int64(AMF_MEMORY_TYPE) , default is AMF_MEMORY_UNKNOWN, Values : AMF_MEMORY_DX11, AMF_MEMORY_DX9, AMF_MEMORY_VULKAN or AMF_MEMORY_UNKNOWN (auto)
---
> #define AMF_VIDEO_ENCODER_MEMORY_TYPE                           L"EngineType"               // amf_int64(AMF_MEMORY_TYPE); default = AMF_MEMORY_UNKNOWN - auto - forces DX9 or DX11, DX12, Vulkan usage for encoder
diff -r hydra-source/91rqhn5vazjcnck4jqjnvwcn94alyzik-source/amf/public/include/core/Compute.h AMF/amf/public/include/core/Compute.h
141c141,145
<         // AMFComputeKernel interface
---
>         // AMFComputeKernel interface
>         void*               (AMF_STD_CALL *GetNative)(AMFComputeKernel* pThis);
>         const wchar_t*      (AMF_STD_CALL *GetIDName)(AMFComputeKernel* pThis);
>         AMF_RESULT          (AMF_STD_CALL *SetArgPlaneNative)(AMFComputeKernel* pThis, amf_size index, void* pPlane, AMF_ARGUMENT_ACCESS_TYPE eAccess);
>         AMF_RESULT          (AMF_STD_CALL *SetArgBufferNative)(AMFComputeKernel* pThis, amf_size index, void* pBuffer, AMF_ARGUMENT_ACCESS_TYPE eAccess);
142a147,157
>         AMF_RESULT          (AMF_STD_CALL *SetArgPlane)(AMFComputeKernel* pThis, amf_size index, AMFPlane* pPlane, AMF_ARGUMENT_ACCESS_TYPE eAccess);
>         AMF_RESULT          (AMF_STD_CALL *SetArgBuffer)(AMFComputeKernel* pThis, amf_size index, AMFBuffer* pBuffer, AMF_ARGUMENT_ACCESS_TYPE eAccess);
>
>         AMF_RESULT          (AMF_STD_CALL *SetArgInt32)(AMFComputeKernel* pThis, amf_size index, amf_int32 data);
>         AMF_RESULT          (AMF_STD_CALL *SetArgInt64)(AMFComputeKernel* pThis, amf_size index, amf_int64 data);
>         AMF_RESULT          (AMF_STD_CALL *SetArgFloat)(AMFComputeKernel* pThis, amf_size index, amf_float data);
>         AMF_RESULT          (AMF_STD_CALL *SetArgBlob)(AMFComputeKernel* pThis, amf_size index, amf_size dataSize, const void* pData);
>
>         AMF_RESULT          (AMF_STD_CALL *GetCompileWorkgroupSize)(AMFComputeKernel* pThis, amf_size workgroupSize[3]);
>
>         AMF_RESULT          (AMF_STD_CALL *Enqueue)(AMFComputeKernel* pThis, amf_size dimension, amf_size globalOffset[3], amf_size globalSize[3], amf_size localSize[3]);
diff -r hydra-source/91rqhn5vazjcnck4jqjnvwcn94alyzik-source/amf/public/include/core/Context.h AMF/amf/public/include/core/Context.h
12c12
< // Copyright (c) 2018 Advanced Micro Devices, Inc. All rights reserved.
---
> // Copyright (c) 2026 Advanced Micro Devices, Inc. All rights reserved.
42a43,45
> #define AMF_SURFACE_MAX_PLANES                     4
> #define AMF_CONTEXT_DISABLE_PLACED_RESOURCES       L"DisablePlacedResources"  // amf_bool, default false; Disable creation of placed resources and create committed resources
>
164a168,171
>     //----------------------------------------------------------------------------------------------
>     // AMFContext2 interface
>     //----------------------------------------------------------------------------------------------
>
180a188,260
>
>     //----------------------------------------------------------------------------------------------
>     // AMFSurface synchronization structure
>     //----------------------------------------------------------------------------------------------
>     typedef struct AMFSharedFenceResource
>     {
>         void* pNext;                                        // reserved for extensions
> #if defined(_WIN32)
>         amf_handle  hFence;
> #else
>         amf_int32   hFence;
> #endif
>         amf_uint64  fenceValue;
>
>         amf_bool    bFenceSubmitted;                        // if true - wait for hFence. ignored if timeline. Vulkan usage only.
>         amf_bool    bFenceTimeline;                         // if true - this is a timeline semaphore or counter. In DX, this should be always true.
>         amf_bool    bFenceNTHandle;                         // The shared semaphore/fence handle is NT handle.
>     } AMFSharedFenceResource;
>
>     //----------------------------------------------------------------------------------------------
>     // AMFSurface share handle struct
>     //----------------------------------------------------------------------------------------------
>
>     typedef struct AMFSharedSurfaceResource
>     {
>         void* pNext;                                        // reserved for extensions
>         amf_bool bCloseSurface;                             // whether call close handle for legacy method e.g. DX11 GetSharedHandle
>         amf_bool bUserControl;                              // whether call close handle in destructor
> #if defined(_WIN32)
>         amf_handle hPlanes[AMF_SURFACE_MAX_PLANES];         // for multi-planar with separate texture allocations
>         amf_handle hHeap[AMF_SURFACE_MAX_PLANES];           // DX12 usage only when AMF_CONTEXT_DISABLE_PLACED_RESOURCES set to false
> #else
>         amf_int32  hPlanes[AMF_SURFACE_MAX_PLANES];
>         amf_int32  hHeap[AMF_SURFACE_MAX_PLANES];
> #endif
>         AMFSize     planeSize[AMF_SURFACE_MAX_PLANES];      // Surface Resolution for each plane
>
>         // rowPitch is currently only used in Vulkan memory in linear allocation, representing plane row pitch in bytes
>         // If the handle is extracted from AMF Vulkan surface, rowPitch should be filled automatically.
>         // Can be extracted from vkGetImageSubresourceLayout
>         //need to be set from Vulkan handle, other memories(DX) are not required.
>         amf_uint64  rowPitch[AMF_SURFACE_MAX_PLANES];
>
>         AMF_SURFACE_FORMAT  eSourceFormat;                  // pixel format of source surface
>         AMF_SURFACE_USAGE  eSourceUsage;                    // AMF usage of source surface
>         AMF_MEMORY_CPU_ACCESS  eSourceAccess;               // CPU access of source surface
>
>         // due to lack of HW support, substitute DXGI/Vulkan formats may be used in AMF surface creation, These are the following AMF formats:
>         // AMF_SURFACE_Y210, AMF_SURFACE_Y216, AMF_SURFACE_Y410, AMF_SURFACE_Y416
>         // this flag indicates whether the emulated format was used in AMF.
>         amf_bool    bEmulatedFormat;                        // if true - substitute format was used
>
>         AMFSharedFenceResource Sync[AMF_SURFACE_MAX_PLANES];
>
>     } AMFSharedSurfaceResource;
>
>     //----------------------------------------------------------------------------------------------
>     // AMFContext3 interface
>     //----------------------------------------------------------------------------------------------
>
>     class AMF_NO_VTABLE AMFContext3 : public AMFContext2
>     {
>     public:
>         AMF_DECLARE_IID(0x8c926813, 0x206a, 0x47a5, 0xa9, 0x3, 0x2c, 0x36, 0x36, 0x6d, 0x6, 0xb7);
>
>         virtual AMF_RESULT          AMF_STD_CALL CreateSharedResourceFromSurface(AMFSurface* src, AMFSharedSurfaceResource* pResource) = 0;
>         virtual AMF_RESULT          AMF_STD_CALL CreateSurfaceFromSharedResource(AMF_MEMORY_TYPE type, const AMFSharedSurfaceResource* pResource, AMFSurface** ppSurface) = 0;
>     };
>     //----------------------------------------------------------------------------------------------
>     // smart pointer
>     //----------------------------------------------------------------------------------------------
>     typedef AMFInterfacePtr_T<AMFContext3> AMFContext3Ptr;
>
388c468
<     AMF_DECLARE_IID(AMFContext2, 0x726241d3, 0xbd46, 0x4e90, 0x99, 0x68, 0x93, 0xe0, 0x7e, 0xa2, 0x98, 0x4d)
---
>     AMF_DECLARE_IID(AMFContext2, 0xd9e9f868, 0x6220, 0x44c6, 0xa2, 0x2f, 0x7c, 0xd6, 0xda, 0xc6, 0x86, 0x46)
diff -r hydra-source/91rqhn5vazjcnck4jqjnvwcn94alyzik-source/amf/public/include/core/Dump.h AMF/amf/public/include/core/Dump.h
9,11c9,11
< //
< // MIT license
< //
---
> //
> // MIT license
> //
40a41,44
> #if !defined(__cplusplus)
> #include <stdbool.h>
> #endif // !defined(__cplusplus)
>
51,53c55,56
<
<         virtual const wchar_t*  AMF_STD_CALL GetDumpBasePath() const = 0;             //  Get application dump base path
<         virtual AMF_RESULT      AMF_STD_CALL SetDumpBasePath(const wchar_t* path) = 0;    //  Set application dump base path
---
>         virtual const wchar_t*  AMF_STD_CALL GetDumpBasePath() const = 0;                   //  Get application dump base path
>         virtual AMF_RESULT      AMF_STD_CALL SetDumpBasePath(const wchar_t* path) = 0;      //  Set application dump base path
58c61
<         virtual const wchar_t*  AMF_STD_CALL GetInputDumpFullName() const = 0;  //  Get full name of dump file
---
>         virtual const wchar_t*  AMF_STD_CALL GetInputDumpFullName() const = 0;      //  Get full name of dump file
63c66
<         virtual const wchar_t*  AMF_STD_CALL GetOutputDumpFullName() const = 0;  //  Get full name of dump file
---
>         virtual const wchar_t*  AMF_STD_CALL GetOutputDumpFullName() const = 0;     //  Get full name of dump file
77,79c80,82
<         amf_long            (AMF_STD_CALL *Acquire)(AMFDump* pThis);
<         amf_long            (AMF_STD_CALL *Release)(AMFDump* pThis);
<         enum AMF_RESULT     (AMF_STD_CALL *QueryInterface)(AMFDump* pThis, const struct AMFGuid *interfaceID, void** ppInterface);
---
>         amf_long        (AMF_STD_CALL *Acquire)(AMFDump* pThis);
>         amf_long        (AMF_STD_CALL *Release)(AMFDump* pThis);
>         enum AMF_RESULT (AMF_STD_CALL *QueryInterface)(AMFDump* pThis, const struct AMFGuid *interfaceID, void** ppInterface);
82,83c85,86
<         const wchar_t*  (AMF_STD_CALL *GetDumpBasePath)(AMFDump* pThis) const;             //  Get application dump base path
<         AMF_RESULT      (AMF_STD_CALL *SetDumpBasePath)(AMFDump* pThis, const wchar_t* path);    //  Set application dump base path
---
>         const wchar_t*  (AMF_STD_CALL *GetDumpBasePath)(AMFDump* pThis);                            //  Get application dump base path
>         AMF_RESULT      (AMF_STD_CALL *SetDumpBasePath)(AMFDump* pThis, const wchar_t* path);       //  Set application dump base path
86,88c89,91
<         bool            (AMF_STD_CALL *IsInputDumpEnabled)(AMFDump* pThis) const;
<         AMF_RESULT      (AMF_STD_CALL *EnableInputDump)(AMFDump* pThis, bool enabled);
<         const wchar_t*  (AMF_STD_CALL *GetInputDumpFullName)(AMFDump* pThis) const;  //  Get full name of dump file
---
>         bool            (AMF_STD_CALL *IsInputDumpEnabled)(AMFDump* pThis);
>         AMF_RESULT      (AMF_STD_CALL *EnableInputDump)(AMFDump* pThis, bool enabled);
>         const wchar_t*  (AMF_STD_CALL *GetInputDumpFullName)(AMFDump* pThis);                       //  Get full name of dump file
91,93c94,96
<         bool            (AMF_STD_CALL *IsOutputDumpEnabled)(AMFDump* pThis) const;
<         AMF_RESULT      (AMF_STD_CALL *EnableOutputDump)(AMFDump* pThis, bool enabled);
<         const wchar_t*  (AMF_STD_CALL *GetOutputDumpFullName)(AMFDump* pThis) const;  //  Get full name of dump file
---
>         bool            (AMF_STD_CALL *IsOutputDumpEnabled)(AMFDump* pThis);
>         AMF_RESULT      (AMF_STD_CALL *EnableOutputDump)(AMFDump* pThis, bool enabled);
>         const wchar_t*  (AMF_STD_CALL *GetOutputDumpFullName)(AMFDump* pThis);                      //  Get full name of dump file
96,97c99,100
<         bool            (AMF_STD_CALL *IsPerSessionDumpEnabled)(AMFDump* pThis) const;
<         void            (AMF_STD_CALL *EnablePerSessionDump)(AMFDump* pThis, bool enabled);
---
>         bool            (AMF_STD_CALL *IsPerSessionDumpEnabled)(AMFDump* pThis);
>         void            (AMF_STD_CALL *EnablePerSessionDump)(AMFDump* pThis, bool enabled);
106d108
<
109c111
< } // namespace
---
> } // namespace amf
diff -r hydra-source/91rqhn5vazjcnck4jqjnvwcn94alyzik-source/amf/public/include/core/PropertyStorageEx.h AMF/amf/public/include/core/PropertyStorageEx.h
81a82,92
>         // Previously, AMFPropertyInfo declared a virtual destructor. This placed a vtable pointer at offset 0,
>         // shifting all other fields by the size of this pointer. This destructor was removed by default.
>         // To retain ABI compatibility, a dummy pointer is prepended to the AMFPropertyInfo definition, occupying
>         // the space previously taken by the vtable pointer. This pointer is intended to never be read or written.
>         // Without it, fields would be read from the incorrect offset.
>         //
>         // To opt into the previous behavior, the macro 'AMF_PROPERTYINFO_USE_VIRTUAL_DESTRUCTOR' can be defined
>         // as a project-wide flag.
> #if !defined(AMF_PROPERTYINFO_USE_VIRTUAL_DESTRUCTOR) || !defined(__cplusplus)
>         void*                           reserved;
> #endif
95,96c106,110
<             name(NULL),
<             desc(NULL),
---
> #if !defined(AMF_PROPERTYINFO_USE_VIRTUAL_DESTRUCTOR)
>             reserved(nullptr),
> #endif
>             name(nullptr),
>             desc(nullptr),
103,113c117
<             pEnumDescription(NULL)
<         {}
<         AMFPropertyInfo(const AMFPropertyInfo& propery) : name(propery.name),
<             desc(propery.desc),
<             type(propery.type),
<             contentType(propery.contentType),
<             defaultValue(propery.defaultValue),
<             minValue(propery.minValue),
<             maxValue(propery.maxValue),
<             accessType(propery.accessType),
<             pEnumDescription(propery.pEnumDescription)
---
>             pEnumDescription(nullptr)
114a119,127
>
> #if defined(AMF_PROPERTYINFO_USE_VIRTUAL_DESTRUCTOR)
>         AMFPropertyInfo(const AMFPropertyInfo& property) = default;
>         AMFPropertyInfo& operator=(const AMFPropertyInfo& property) = default;
>
>         // The AMFPropertyInfo virtual destructor was removed by default. To remain
>         // backwards compatible with code that relies upon this virtual destructor,
>         // the 'AMF_PROPERTYINFO_USE_VIRTUAL_DESTRUCTOR' macro can be defined as a project-wide flag,
>         // which will add the virtual destructor back into the AMFPropertyInfo definition.
115a129
> #endif
130,140d143
<         AMFPropertyInfo& operator=(const AMFPropertyInfo& propery)
<         {
<             name = propery.name;
<             desc = propery.desc;
<             type = propery.type;
<             contentType = propery.contentType;
<             defaultValue = propery.defaultValue;
<             minValue = propery.minValue;
<             maxValue = propery.maxValue;
<             accessType = propery.accessType;
<             pEnumDescription = propery.pEnumDescription;
142,143d144
<             return *this;
<         }
155a157,161
>
>         // The AMF runtime is compiled with MSVC on Windows. MSVC places overloaded virtual methods into the vtable in reverse declaration order.
>         // Therefore, the declaration order of these overloads is reversed for callers on Windows that use compilers that do not use the MSVC ABI.
>         // Otherwise, calls to these overloads could map to the wrong method within the AMF runtime.
> #if defined(_MSC_VER) || !defined(_WIN32)
157a164,167
> #else
>         virtual AMF_RESULT          AMF_STD_CALL GetPropertyInfo(const wchar_t* name, const AMFPropertyInfo** ppInfo) const = 0;
>         virtual AMF_RESULT          AMF_STD_CALL GetPropertyInfo(amf_size index, const AMFPropertyInfo** ppInfo) const = 0;
> #endif
188d197
<
189a199,206
>         // The AMF runtime is compiled with MSVC on Windows. MSVC places overloaded virtual methods into the vtable in reverse declaration order.
>         // Therefore, on Windows, the order of these function pointers must be reversed to reflect the vtable layout of their corresponding methods in the AMF runtime.
>         // On Linux, in the AMF runtime, overloaded virtual methods are placed into the vtable in the order of declaration.
>         // Therefore, on Linux, these function pointers do not have their order reversed.
> #if defined(_WIN32)
>         AMF_RESULT          (AMF_STD_CALL *GetPropertyInfo)(AMFPropertyStorageEx* pThis, const wchar_t* name, const AMFPropertyInfo** ppInfo);
>         AMF_RESULT          (AMF_STD_CALL *GetPropertyInfoAt)(AMFPropertyStorageEx* pThis, amf_size index, const AMFPropertyInfo** ppInfo);
> #else
191a209
> #endif
diff -r hydra-source/91rqhn5vazjcnck4jqjnvwcn94alyzik-source/amf/public/include/core/Surface.h AMF/amf/public/include/core/Surface.h
12c12
< // Copyright (c) 2018 Advanced Micro Devices, Inc. All rights reserved.
---
> // Copyright (c) 2026 Advanced Micro Devices, Inc. All rights reserved.
77a78
>         AMF_SURFACE_R32G8X24,           ///< 26 - packed 4:4 - 32-bit R; 8-bit G - 64 bit total
80c81
<         AMF_SURFACE_LAST = AMF_SURFACE_R16
---
>         AMF_SURFACE_LAST = AMF_SURFACE_R32G8X24
diff -r hydra-source/91rqhn5vazjcnck4jqjnvwcn94alyzik-source/amf/public/include/core/Variant.h AMF/amf/public/include/core/Variant.h
45a46,48
>
> #include <sstream>
>
876c879
<         sprintf(buff, "%" AMFPRId64, value);
---
>         snprintf(buff, sizeof(buff), "%" AMFPRId64, value);
937a941,951
>     struct AMFReadOnlyStreamBuf : public std::streambuf
>     {
>         AMFReadOnlyStreamBuf(const char* pData, amf_size size)
>         {
>             if (pData != nullptr && size > 0)
>             {
>                 char* p = const_cast<char*>(pData);
>                 setg(p, p, p + size);
>             }
>         }
>     };
943d956
<         int readElements = 0;
947c960,965
<             readElements = sscanf(value.c_str(), "0x%" AMFPRIx64, &tmp);
---
>             AMFReadOnlyStreamBuf buf(value.c_str() + 2, value.size() - 2);
>             std::istream iss(&buf);
>             if (iss >> std::hex >> tmp)
>             {
>                 return tmp;
>             }
951,955c969,974
<             readElements = sscanf(value.c_str(), "%" AMFPRId64, &tmp);
<         }
<         if (readElements)
<         {
<             return tmp;
---
>             AMFReadOnlyStreamBuf buf(value.c_str(), value.size());
>             std::istream iss(&buf);
>             if (iss >> tmp)
>             {
>                 return tmp;
>             }
964,965d982
<         amf_double tmp = 0;
<         int readElements = 0;
967,970d983
<         {
<             readElements = sscanf(value.c_str(), "%lf", &tmp);
<         }
<         if (readElements)
972c985,991
<             return tmp;
---
>             AMFReadOnlyStreamBuf buf(value.c_str(), value.size());
>             std::istream iss(&buf);
>             amf_double tmp = 0;
>             if (iss >> tmp)
>             {
>                 return tmp;
>             }
980,981d998
<         amf_float tmp = 0;
<         int readElements = 0;
984,988c1001,1007
<             readElements = sscanf(value.c_str(), "%f", &tmp);
<         }
<         if (readElements)
<         {
<             return tmp;
---
>             AMFReadOnlyStreamBuf buf(value.c_str(), value.size());
>             std::istream iss(&buf);
>             amf_float tmp = 0;
>             if (iss >> tmp)
>             {
>                 return tmp;
>             }
1160c1179
<         sprintf(buff, "%d,%d,%d,%d", value.left, value.top, value.right, value.bottom);
---
>         snprintf(buff, sizeof(buff), "%d,%d,%d,%d", value.left, value.top, value.right, value.bottom);
1167c1186
<         sprintf(buff, "%d,%d", value.width, value.height);
---
>         snprintf(buff, sizeof(buff), "%d,%d", value.width, value.height);
1174c1193
<         sprintf(buff, "%d,%d", value.x, value.y);
---
>         snprintf(buff, sizeof(buff), "%d,%d", value.x, value.y);
1209c1228
<         sprintf(buff, "%u,%u", value.num, value.den);
---
>         snprintf(buff, sizeof(buff), "%u,%u", value.num, value.den);
1216c1235
<         sprintf(buff, "%u,%u", value.num, value.den);
---
>         snprintf(buff, sizeof(buff), "%u,%u", value.num, value.den);
1223c1242
<         sprintf(buff, "%u,%u,%u,%u", value.r, value.g, value.b, value.a);
---
>         snprintf(buff, sizeof(buff), "%u,%u,%u,%u", value.r, value.g, value.b, value.a);
1231d1249
<         int readElements = 0;
1234,1238c1252,1261
<             readElements = sscanf(value.c_str(), "%d,%d,%d,%d", &tmp.left, &tmp.top, &tmp.right, &tmp.bottom);
<         }
<         if (readElements)
<         {
<             return tmp;
---
>             AMFReadOnlyStreamBuf buf(value.c_str(), value.size());
>             std::istream iss(&buf);
>             char c1{}, c2{}, c3{};
>             if ((iss >> tmp.left >> c1
>                      >> tmp.top >> c2
>                      >> tmp.right >> c3
>                      >> tmp.bottom) && (c1 == ',') && (c2 == ',') && (c3 == ','))
>             {
>                 return tmp;
>             }
1248d1270
<         int readElements = 0;
1251,1262c1273,1280
<           if (strchr(value.c_str(), ',') != nullptr)
<           {
<             readElements = sscanf(value.c_str(), "%d,%d", &tmp.width, &tmp.height);
<           }
<           else if (strchr(value.c_str(), 'x') != nullptr)
<           {
<             readElements = sscanf(value.c_str(), "%dx%d", &tmp.width, &tmp.height);
<           }
<         }
<         if (readElements)
<         {
<             return tmp;
---
>             AMFReadOnlyStreamBuf buf(value.c_str(), value.size());
>             std::istream iss(&buf);
>             char sep{};
>             if ((iss >> tmp.width >> sep
>                      >> tmp.height) && (sep == ',' || sep == 'x'))
>             {
>                 return tmp;
>             }
1271d1288
<         int readElements = 0;
1274,1278c1291,1299
<             readElements = sscanf(value.c_str(), "%d,%d", &tmp.x, &tmp.y);
<         }
<         if (readElements)
<         {
<             return tmp;
---
>             AMFReadOnlyStreamBuf buf(value.c_str(), value.size());
>             std::istream iss(&buf);
>             char sep{};
>
>             if ((iss >> tmp.x >> sep
>                      >> tmp.y) && (sep == ','))
>             {
>                 return tmp;
>             }
1287d1307
<         int readElements = 0;
1290,1294c1310,1317
<             readElements = sscanf(value.c_str(), "%f,%f", &tmp.width, &tmp.height);
<         }
<         if (readElements)
<         {
<             return tmp;
---
>             AMFReadOnlyStreamBuf buf(value.c_str(), value.size());
>             std::istream iss(&buf);
>             char sep{};
>             if ((iss >> tmp.width >> sep
>                      >> tmp.height) && (sep == ','))
>             {
>                 return tmp;
>             }
1303d1325
<         int readElements = 0;
1306,1310c1328,1335
<             readElements = sscanf(value.c_str(), "%f,%f", &tmp.x, &tmp.y);
<         }
<         if (readElements)
<         {
<             return tmp;
---
>             AMFReadOnlyStreamBuf buf(value.c_str(), value.size());
>             std::istream iss(&buf);
>             char sep{};
>             if ((iss >> tmp.x >> sep
>                      >> tmp.y) && (sep == ','))
>             {
>                 return tmp;
>             }
1319d1343
<         int readElements = 0;
1322,1326c1346,1354
<             readElements = sscanf(value.c_str(), "%f,%f,%f", &tmp.x, &tmp.y, &tmp.z);
<         }
<         if (readElements)
<         {
<             return tmp;
---
>             AMFReadOnlyStreamBuf buf(value.c_str(), value.size());
>             std::istream iss(&buf);
>             char c1{}, c2{};
>             if ((iss >> tmp.x >> c1
>                      >> tmp.y >> c2
>                      >> tmp.z) && (c1 == ',') && (c2 == ','))
>             {
>                 return tmp;
>             }
1335d1362
<         int readElements = 0;
1338,1342c1365,1374
<             readElements = sscanf(value.c_str(), "%f,%f,%f,%f", &tmp.x, &tmp.y, &tmp.z, &tmp.w);
<         }
<         if (readElements)
<         {
<             return tmp;
---
>             AMFReadOnlyStreamBuf buf(value.c_str(), value.size());
>             std::istream iss(&buf);
>             char c1{}, c2{}, c3{};
>             if ((iss >> tmp.x >> c1
>                      >> tmp.y >> c2
>                      >> tmp.z >> c3
>                      >> tmp.w) && (c1 == ',') && (c2 == ',') && (c3 == ','))
>             {
>                 return tmp;
>             }
1351d1382
<         int readElements = 0;
1354,1358c1385,1392
<             readElements = sscanf(value.c_str(), "%u,%u", &tmp.num, &tmp.den);
<         }
<         if (readElements)
<         {
<             return tmp;
---
>             AMFReadOnlyStreamBuf buf(value.c_str(), value.size());
>             std::istream iss(&buf);
>             char sep{};
>             if ((iss >> tmp.num >> sep
>                      >> tmp.den) && (sep == ','))
>             {
>                 return tmp;
>             }
1367d1400
<         int readElements = 0;
1370,1374c1403,1410
<             readElements = sscanf(value.c_str(), "%u,%u", &tmp.num, &tmp.den);
<         }
<         if (readElements)
<         {
<             return tmp;
---
>             AMFReadOnlyStreamBuf buf(value.c_str(), value.size());
>             std::istream iss(&buf);
>             char sep{};
>             if ((iss >> tmp.num >> sep
>                      >> tmp.den) && (sep == ','))
>             {
>                 return tmp;
>             }
1382,1386c1418,1421
<         int readElements = 0;
<         amf_uint32 r = 0;
<         amf_uint32 g = 0;
<         amf_uint32 b = 0;
<         amf_uint32 a = 0;
---
>         amf_uint8 r = 0;
>         amf_uint8 g = 0;
>         amf_uint8 b = 0;
>         amf_uint8 a = 0;
1388,1391d1422
<         {
<             readElements = sscanf(value.c_str(), "%u,%u,%u,%u", &r, &g, &b, &a);
<         }
<         if (readElements)
1393c1424,1433
<             return AMFConstructColor((amf_uint8)r, (amf_uint8)g, (amf_uint8)b, (amf_uint8)a);
---
>             AMFReadOnlyStreamBuf buf(value.c_str(), value.size());
>             std::istream iss(&buf);
>             char c1{}, c2{}, c3{};
>             if ((iss >> r >> c1
>                      >> g >> c2
>                      >> b >> c3
>                      >> a) && (c1 == ',') && (c2 == ',') && (c3 == ','))
>             {
>                 return AMFConstructColor(r, g, b, a);
>             }
1925c1965
<         char* ret = 0;
---
>         char* pRet = 0;
1928,1929c1968,1970
<             ret = (char*)amf_variant_alloc(sizeof(char)*(strlen(pFrom) + 1));
<             if (ret)
---
>             size_t len = strlen(pFrom) + 1;
>             pRet = (char*)amf_variant_alloc(sizeof(char)*len);
>             if (pRet)
1931c1972
<                 strcpy(ret, pFrom);
---
>                 snprintf(pRet, len, "%s", pFrom);
1934c1975
<         return ret;
---
>         return pRet;
1944c1985
<         wchar_t* ret = 0;
---
>         wchar_t* pRet = 0;
1947,1948c1988,1990
<             ret = (wchar_t*)amf_variant_alloc(sizeof(wchar_t)*(wcslen(pFrom) + 1));
<             if (ret)
---
>             size_t len = wcslen(pFrom) + 1;
>             pRet = (wchar_t*)amf_variant_alloc(sizeof(wchar_t)*len);
>             if (pRet)
1950c1992
<                 wcscpy(ret, pFrom);
---
>                 swprintf(pRet, len, L"%ls", pFrom);
1953c1995
<         return ret;
---
>         return pRet;
diff -r hydra-source/91rqhn5vazjcnck4jqjnvwcn94alyzik-source/amf/public/include/core/Version.h AMF/amf/public/include/core/Version.h
54c54
< #define AMF_VERSION_RELEASE     2
---
> #define AMF_VERSION_RELEASE     3
```
When I checkout the upstream tag v1.5.2 and do the same diff with Hydra's source artifact for v1.5.3 I get the following diff. This implies to me that the original tag for v1.5.3 did not include all the required changes for the release, hence the subseqent force push.

Results of Second Diff
```diff
diff -r hydra-source/91rqhn5vazjcnck4jqjnvwcn94alyzik-source/amf/public/include/core/Context.h AMF/amf/public/include/core/Context.h
388c388
<     AMF_DECLARE_IID(AMFContext2, 0x726241d3, 0xbd46, 0x4e90, 0x99, 0x68, 0x93, 0xe0, 0x7e, 0xa2, 0x98, 0x4d)
---
>     AMF_DECLARE_IID(AMFContext2, 0xd9e9f868, 0x6220, 0x44c6, 0xa2, 0x2f, 0x7c, 0xd6, 0xda, 0xc6, 0x86, 0x46)
Only in AMF/: .git
diff -r hydra-source/91rqhn5vazjcnck4jqjnvwcn94alyzik-source/README.md AMF/README.md
24c24
<     * Ubuntu 24.04.4 / 26.04.1
---
>     * Ubuntu 24.04.4 / 26.04.0
44c44
< * Version 1.5.3: AMD Software: Adrenalin Edition 26.9.2 (26.20.15.02) or newer. Added color matrix support for VideoConverter and VideoDecoder. Added initial VPE support for VideoConverter. Added cursor embedding support for DirectCapture. Added rotation support for VideoConverter. Updated FFmpeg to 8.1.2.
---
> * Version 1.5.2: AMD Radeon Software Adrenalin Edition 26.5.1 (26.10.07.01) or newer. Updated FFmpeg to 8.0.1.
46c46
<   **Note:** Rotation is currently available when VPE is not enabled.
---
>   **Note:** The AMF Linux release will be available shortly after the Radeon Software Adrenalin Edition driver release.
48,59c48,58
< * Version 1.5.2: AMD Software: Adrenalin Edition 26.5.1 (26.10.07.01) or newer. Updated FFmpeg to 8.0.1.
< * Version 1.5.0: AMD Software: Adrenalin Edition 25.10.1 (25.20.21.01) or newer. Added 4:4:4/4:2:2 chroma subsampling support for VideoConverter color space conversion and scaling. Samples updated to VS 2022.
< * Version 1.4.36: AMD Software: Adrenalin Edition 25.1.1 (24.30.31.03) or newer. Added B-frame support and picture management options for AV1 encoder. New high quality presets for HEVC and AVC encoders. New SimpleFRC sample app.
< * Version 1.4.35: AMD Software: Adrenalin Edition 24.9.1 (24.20.11.01) or newer. Added multi-HW instance encoder mode. Updated FFmpeg to 7.0. Added split frame encoding.
< * Version 1.4.34: AMD Software: Adrenalin Edition 24.6.1 (24.10.21.01) or newer. Added Linux support for DVR sample. New HEVC header insertion mode. Stable support for RADV drivers for AMF on Linux in VideoConverter/HQScaler/VideoEncoder and experimental for decoder. Added DX11 support for FRC component.
< * Version 1.4.33: AMD Software: Adrenalin Edition 24.1.1 (23.40.02) or newer. Added native DX12 support for encoding and PreAnalysis. Switched to public Vulkan Khronos extensions for decoder. AMF on Linux can now be used with AMD Pro Vulkan, and experimentally with RADV drivers.
< * Version 1.4.32: AMD Software: Adrenalin Edition 23.12.1 (23.30.13.01) or newer. Added new FRC component and API doc. Added new VQEnhancer doc. Improved presenters. Updated FFmpeg to 6.0.
< * Version 1.4.30: AMD Software: Adrenalin Edition 23.5.2 (23.10.01.45) or newer. Added AMF wrappers for AVC / HEVC / AV1 FFmpeg software encoders, frame in -> slice / tile output support for AVC / HEVC / AV1 encoders, and multi-monitor support for DVR. Updated FFmpeg to 5.1.2.
< * Version 1.4.29: AMD Software: Adrenalin Edition 23.1.2 (22.40.01.34) or newer. Added SmartAccess Video for AVC / HEVC / AV1. New options for VQEnhancer and AV1 encoder components. Switched to Markdown based API docs which enable easier open source developer contributions.
< * Version 1.4.28: AMD Software: Adrenalin Edition 22.12.1 (22.40.00.24) or newer. Added AV1 encoding support and 12-bit AV1 decoding. New VQEnhancer component. New AVC / HEVC encoder rate control methods.
< * Version 1.4.26: AMD Software: Adrenalin Edition 22.7.1 (22.20.15.01) or newer. Added new PAQ, TAQ, and high motion quality boost modes for PreAnalysis. New HQScaler sharpness, low latency decoder and temporal SVC encoder options.
< * Version 1.4.24: AMD Software: Adrenalin Edition 22.3.1 (21.50.02.01) or newer. Added new AMD Direct Capture mode, new HQScaler feature(Bilinear/Bicubic/FSR), new Vulkan HEVC encoder on Navi family, improvements on H264 Vulkan encoding.
---
> * Version 1.5.0: AMD Radeon Software Adrenalin Edition 25.10.1 (25.20.21.01) or newer. Added 4:4:4/4:2:2 chroma subsampling support for VideoConverter color space conversion and scaling. Samples updated to VS 2022.
> * Version 1.4.36: AMD Radeon Software Adrenalin Edition 25.1.1 (24.30.31.03) or newer. Added B-frame support and picture management options for AV1 encoder. New high quality presets for HEVC and AVC encoders. New SimpleFRC sample app.
> * Version 1.4.35: AMD Radeon Software Adrenalin Edition 24.9.1 (24.20.11.01) or newer. Added multi-HW instance encoder mode. Updated FFmpeg to 7.0. Added split frame encoding.
> * Version 1.4.34: AMD Radeon Software Adrenalin Edition 24.6.1 (24.10.21.01) or newer. Added Linux support for DVR sample. New HEVC header insertion mode. Stable support for RADV drivers for AMF on Linux in VideoConverter/HQScaler/VideoEncoder and experimental for decoder. Added DX11 support for FRC component.
> * Version 1.4.33: AMD Radeon Software Adrenalin Edition 24.1.1 (23.40.02) or newer. Added native DX12 support for encoding and PreAnalysis. Switched to public Vulkan Khronos extensions for decoder. AMF on Linux can now be used with AMD Pro Vulkan, and experimentally with RADV drivers.
> * Version 1.4.32: AMD Radeon Software Adrenalin Edition 23.12.1 (23.30.13.01) or newer. Added new FRC component and API doc. Added new VQEnhancer doc. Improved presenters. Updated FFmpeg to 6.0.
> * Version 1.4.30: AMD Radeon Software Adrenalin Edition 23.5.2 (23.10.01.45) or newer. Added AMF wrappers for AVC / HEVC / AV1 FFmpeg software encoders, frame in -> slice / tile output support for AVC / HEVC / AV1 encoders, and multi-monitor support for DVR. Updated FFmpeg to 5.1.2.
> * Version 1.4.29: AMD Radeon Software Adrenalin Edition 23.1.2 (22.40.01.34) or newer. Added SmartAccess Video for AVC / HEVC / AV1. New options for VQEnhancer and AV1 encoder components. Switched to Markdown based API docs which enable easier open source developer contributions.
> * Version 1.4.28: AMD Radeon Software Adrenalin Edition 22.12.1 (22.40.00.24) or newer. Added AV1 encoding support and 12-bit AV1 decoding. New VQEnhancer component. New AVC / HEVC encoder rate control methods.
> * Version 1.4.26: AMD Radeon Software Adrenalin Edition 22.7.1 (22.20.15.01) or newer. Added new PAQ, TAQ, and high motion quality boost modes for PreAnalysis. New HQScaler sharpness, low latency decoder and temporal SVC encoder options.
> * Version 1.4.24: AMD Radeon Software Adrenalin Edition 22.3.1 (21.50.02.01) or newer. Added new AMD Direct Capture mode, new HQScaler feature(Bilinear/Bicubic/FSR), new Vulkan HEVC encoder on Navi family, improvements on H264 Vulkan encoding.
```
#### Tracking
Closes https://github.com/NixOS/nixpkgs/issues/581100.

## Things done

- [x] Fits [CONTRIBUTING.md], [pkgs/README.md], [maintainers/README.md] and other READMEs.
- [x] Follows the [automation/AI policy].
- Built on platform:
  - [x] x86_64-linux
  - [ ] aarch64-linux
  - [ ] aarch64-darwin
- Tested, as applicable:
  - [ ] Basic functionality of all binary files, usually in `./result/bin/`.
  - [ ] Ran `nixpkgs-review` on this PR. See [nixpkgs-review usage].
  - [ ] [Package tests] at `passthru.tests`.
  - [ ] [NixOS tests] in [nixos/tests].
  - [ ] Tests in [lib/tests] or [pkgs/test] for functions and "core" functionality.
- Nixpkgs Release Notes
  - [ ] Package update: when the change is major or breaking.
- NixOS Release Notes
  - [ ] Module addition: when adding a new NixOS module.
  - [ ] Module update: when the change is significant.

[Package tests]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md#package-tests
[NixOS tests]: https://nixos.org/manual/nixos/unstable/index.html#sec-nixos-tests
[nixpkgs-review usage]: https://github.com/Mic92/nixpkgs-review#usage

[CONTRIBUTING.md]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md
[automation/AI policy]: https://github.com/NixOS/nixpkgs/blob/master/CONTRIBUTING.md#automationai-policy
[lib/tests]: https://github.com/NixOS/nixpkgs/blob/master/lib/tests
[maintainers/README.md]: https://github.com/NixOS/nixpkgs/blob/master/maintainers/README.md
[nixos/tests]: https://github.com/NixOS/nixpkgs/blob/master/nixos/tests
[pkgs/README.md]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/README.md
[pkgs/test]: https://github.com/NixOS/nixpkgs/blob/master/pkgs/test

---
GitHub: https://github.com/NixOS/nixpkgs/pull/583431
base-commit: 58344f953c72b2354e881e75d67833768c511fe8
