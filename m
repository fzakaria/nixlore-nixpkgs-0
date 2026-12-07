From: "samueldr-at-cyberus" <samueldr-at-cyberus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] freerdp: 3.33.1 -> 3.34.0
Date: Mon, 07 Dec 2026 13:34:09 +0000
Message-ID: <596015.c7483683012@nixpkgs.nixlore.dev>
In-Reply-To: <596015@nixpkgs.nixlore.dev>
References: <596015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/596015#issuecomment-7483683012
X-GitHub-Login: samueldr-at-cyberus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This PR would resolve the following security advisories:

| ID | Title | Assessment (upstream) |
|---------------------|-------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------|--------|
| GHSA-qf9q-f4vw-jr8h | FreeRDP TSMF cross-channel callback use after free in delayed playback acknowledgement                                                                                                          | Low    |
| GHSA-px4h-8gv2-695h | Signed-integer overflow in `freerdp_assistance_parse_connection_string1` defeats the token-count guard, causing a stack out-of-bounds write and client crash via a crafted `.msrcIncident` file | Low    |
| GHSA-q3m9-j3f4-8g9j | Heap overflow in `.msrcIncident` parsing on 32-bit builds (`fileSize.s + 2` wrap)                                                                                                               | Low    |
| GHSA-frvw-9f85-g9wx | Heap overflow from 32-bit size wrap when saving `selectedmonitors` to a `.rdp` file                                                                                                             | Low    |
| GHSA-gjfp-736x-92hj | FreeRDP 3.33.1: Windows RDPDR hotplug worker can outlive the plugin and write to freed memory                                                                                                   | Low    |
| GHSA-3wx3-895w-2f4x | FreeRDP proxy retains unbounded static-channel data while its backend is pending                                                                                                                | Medium |
| GHSA-prmq-526m-w8vh | FreeRDP TSMF geometry race writes beyond a video rectangle allocation                                                                                                                           | Medium |
| GHSA-m6hp-4798-x78x | FreeRDP client aborts on a clipboard file range offset above `INT64_MAX`                                                                                                                        | Medium |
| GHSA-9vf8-9p84-28m7 | FreeRDP TSMF client use-after-free when closing the channel frees a callback a live stream ack thread still uses                                                                                | High   |
| GHSA-q6xv-9q28-5fw9 | Heap buffer overflow via 32-bit size truncation in .rdp file loading (freerdp_client_parse_rdp_file_ex)                                                                                         | Medium |
| GHSA-vfrr-9j6p-4pmp | Integer overflow in cliprdr FILECONTENTS_RESPONSE length leads to ~4 GiB heap overflow in the FreeRDP client                                                                                    | Low    |
| GHSA-p5v9-hjw3-5vmc | FIPS padding writes 7 bytes past the client send buffer (`rdp_security_stream_out`)                                                                                                             | Medium |
| GHSA-8jpm-c2mx-528q | Heap buffer overflow in Remote Assistance client: 32-bit integer overflow in `remdesk_send_ctl_authenticate_pdu()` allocation size                                                              | Low    |
| GHSA-632x-m3j5-h676 | cliprdr: 32-bit `size_t` truncation in `cliprdr_packet_new()` undersizes the format-list buffer (heap overflow / server abort)                                                                  | Low    |
| GHSA-cgj9-v847-mprc | freerdp-proxy: heap use-after-free race in pf_channel_rdpdr_client_pass_message when the connection to the target server drops                                                                  | Medium |
| GHSA-x63q-m64m-pv42 | NSCodec SSE2 encoder reads past the source buffer when width is not a multiple of 8                                                                                                             | Medium |
| GHSA-p5wf-25qm-3x6p | Memory Leak in FreeRDP RDPEWA Client CBOR Request Decoder                                                                                                                                       | Medium |
| GHSA-59wv-c4gf-xchm | Incomplete fix in 78e1d69d: input_send_fastpath_synchronize_event warns about undefined FastPath sync flags but never masks them, aborting freerdp-proxy via WINPR_ASSERT(eventFlags < 0x20)    |        |
| GHSA-v9fc-6453-9h7x | Uninitialized heap disclosure in emulated GIDS smartcard: failed RSA decryption reported as success                                                                                             | Medium |
| GHSA-wr95-2j89-rj7q | Server static channel reassembly is still unbounded for SHOW_PROTOCOL channels (cliprdr, rdpdr, rail) - incomplete fix of GHSA-xm53-352c-57jw                                                   | Medium |
| GHSA-8jhq-738h-2cjp | IMA ADPCM encoder: fix 6c98f23c1 is incomplete and adds a use-after-free read                                                                                                                   | Medium |
| GHSA-jjh5-2wqf-563h | RDPDR Double-Free via Concurrent Static Channel and DRDYNVC Bridge Delivery                                                                                                                     | Medium |
| GHSA-4279-pc2j-g5qx | Heap use-after-free in the RDPDR smartcard channel                                                                                                                                              | Low    |
| GHSA-57j3-mvp3-mv9h | sspi_ContextBufferAllocTableGrow pairs linear +128 growth from a4cbc6fd (ANT-2026-4L09BXL5) with exponential cMaxEntries/2 ZeroMemory, leaving uninitialized slots and wiping live SSPI handles |        |
| GHSA-qf8f-m862-j4mx | freerdp-proxy rdpdr: unsynchronized computer-name handoff between session threads crashes the proxy                                                                                             | Medium |
| GHSA-j93v-mmg4-jcq4 | 32-bit size wrap in `credssp_auth_encrypt()` lets a malicious server overflow the client heap via rdpear                                                                                        | Medium |
| GHSA-rhf8-6ghx-jf25 | SCARD_IOCTL_TRANSMIT Reply Discloses Client Heap Memory to the Server for Smartcard Redir.                                                                                                      | Medium |
| GHSA-52h3-ghq9-mp86 | unbounded memory leak in the window-state order path when `windowRects` parsing fails                                                                                                           | Medium |
| GHSA-4m5j-rqj3-q4v6 | Integer overflow in rdpdr server write-request allocation: heap overflow or forced process abort via `DriveWriteFile`                                                                           | Medium |
| GHSA-3f35-rx2m-4g6q | rdpsnd server: rejected client audio format returns success, leaving `out_frames` out of step with `out_buffer` → out-of-bounds write in `rdpsnd_server_send_samples`                           | Medium |
| GHSA-3q46-x4pm-jmwg | Race condition in rdpsnd server channel: lock-free SNDC_FORMATS handling crashes the server (use-after-free / division by zero)                                                                 | Medium |
| GHSA-84f6-q483-jwjc | Divide-by-zero in rdpsnd server: a malicious RDP client crashes the server with a crafted DVI ADPCM block alignment                                                                             | Medium |
| GHSA-jrqx-86jj-48p9 | rdpsnd client: unbounded hip_decode() output in freerdp_dsp_decode_mp3 causes server-triggered heap buffer overflow (incomplete fix of GHSA-52xc-5973-w5vv / CVE-2026-110837)                   | High   |
| GHSA-c6jh-6wvx-5xvr | rdpewa client: server-controlled CBOR integers reach WINPR_ASSERTING_INT_CAST and abort the client                                                                                              | Medium |
| GHSA-8g85-3hj3-97rg | Heap Buffer Overflow in MP3 Audio Decoding in Builds Using LAME                                                                                                                                 | Medium |
| GHSA-223f-xp9f-5p4c | rdpsnd server frees client_formats without the lock while SendSamples reads it (heap use-after-free)                                                                                            | High   |
| GHSA-v57c-65hw-v6vr | NULL-pointer dereference in update_gdi_patblt/update_gdi_polygon_cb: unchecked brush_cache_get miss on CACHED_BRUSH style crashes the client (server-triggered)                                 |        |
| GHSA-hxr8-g765-5ww6 | FreeRDP's AAD/AVD OAuth client accepts a TLS certificate for the wrong hostname                                                                                                                 | High   |
