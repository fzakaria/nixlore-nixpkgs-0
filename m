From: "benbot" <benbot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: monado: segfault on startup
Date: Sat, 06 Sep 2025 13:10:26 +0000
Message-ID: <439075.c3262126610@nixpkgs.nixlore.dev>
In-Reply-To: <439075@nixpkgs.nixlore.dev>
References: <439075@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/439075#issuecomment-3262126610
X-GitHub-Login: benbot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was reading through that dump and it seemed like the error was that my headset wasn't plugged in, so i plugged it in, now it gives me a whole new segfault 😓 

```
Sep 06 09:09:31 darch systemd[2271]: Started Monado XR runtime service module.
Sep 06 09:09:31 darch monado-service[79383]: XRT_JSON_LOG=FALSE (nil)
Sep 06 09:09:31 darch monado-service[79383]: XRT_METRICS_FILE=(null) (nil)
Sep 06 09:09:31 darch monado-service[79383]: XRT_LOG=warn (nil)
Sep 06 09:09:31 darch monado-service[79383]: IPC_LOG=info (nil)
Sep 06 09:09:31 darch monado-service[79383]:  INFO [ipc_server_main] Monado(XRT) by Collabora et al 'GIT-NOTFOUND' starting up...
Sep 06 09:09:31 darch monado-service[79383]: XRT_DEBUG_GUI=FALSE (nil)
Sep 06 09:09:31 darch monado-service[79383]: IPC_EXIT_ON_DISCONNECT=FALSE (off)
Sep 06 09:09:31 darch monado-service[79383]: PROBER_LOG=info (nil)
Sep 06 09:09:31 darch monado-service[79383]: XRT_TRACK_VARIABLES=FALSE (nil)
Sep 06 09:09:31 darch monado-service[79383]: QWERTY_ENABLE=FALSE (nil)
Sep 06 09:09:31 darch monado-service[79383]: SIMULATED_ENABLE=FALSE (nil)
Sep 06 09:09:31 darch monado-service[79383]: PSVR_ENABLE=TRUE (nil)
Sep 06 09:09:31 darch monado-service[79383]: PSVR_LOG=warn (nil)
Sep 06 09:09:31 darch monado-service[79383]: ARDUINO_ENABLE=TRUE (nil)
Sep 06 09:09:31 darch monado-service[79383]: DAYDREAM_ENABLE=TRUE (nil)
Sep 06 09:09:31 darch monado-service[79383]: QWERTY_ENABLE=FALSE (nil)
Sep 06 09:09:32 darch monado-service[79383]: P_OVERRIDE_ACTIVE_CONFIG=(null) (nil)
Sep 06 09:09:32 darch monado-service[79383]: SIMULA_CONFIG_PATH=(null) (nil)
Sep 06 09:09:32 darch monado-service[79383]: STEAMVR_LH_ENABLE=TRUE (1)
Sep 06 09:09:32 darch monado-service[79383]: LIGHTHOUSE_LOG=info (nil)
Sep 06 09:09:32 darch monado-service[79383]:  INFO [steamvr_lh_create_devices] Found SteamVR install: /home/benbot/.local/share/Steam/steamapps/common/SteamVR
Sep 06 09:09:32 darch monado-service[79383]: LH_LOAD_SLIMEVR=FALSE (nil)
Sep 06 09:09:32 darch monado-service[79383]:  INFO [TrackedDeviceAdded] New device added: LHR-C364DCE5
Sep 06 09:09:32 darch monado-service[79383]:  INFO [TrackedDeviceAdded] Found lighthouse HMD: LHR-C364DCE5
Sep 06 09:09:32 darch monado-service[79383]:  INFO [init_chaperone] Found info for universe 1744231465
Sep 06 09:09:32 darch monado-service[79383]:  INFO [init_chaperone] Initialized chaperone data.
Sep 06 09:09:33 darch systemd-coredump[79396]: [🡕] Process 79383 (monado-service) of user 1000 dumped core.
                                               
                                               Module /nix/store/7fbd2payyl320bvmj9kf1w203gn3fpdk-monado-25.0.0/bin/monado-service without build-id.
                                               Module libSDL3.so.0 without build-id.
                                               Module libgomp.so.1 without build-id.
                                               Module libgfortran.so.5 without build-id.
                                               Module libbz2.so.1 without build-id.
                                               Module libzstd.so.1 without build-id.
                                               Module liblzma.so.5 without build-id.
                                               Module libXdmcp.so.6 without build-id.
                                               Module libXau.so.6 without build-id.
                                               Module libjsoncpp.so.26 without build-id.
                                               Module liblapacke.so.3 without build-id.
                                               Module libcblas.so.3 without build-id.
                                               Module libpcre2-8.so.0 without build-id.
                                               Module libffi.so.8 without build-id.
                                               Module libunwind.so.8 without build-id.
                                               Module liborc-0.4.so.0 without build-id.
                                               Module libcap.so.2 without build-id.
                                               Module libmd.so.0 without build-id.
                                               Module libgcc_s.so.1 without build-id.
                                               Module libstdc++.so.6 without build-id.
                                               Module libcjson.so.1 without build-id.
                                               Module libvulkan.so.1 without build-id.
                                               Module libdrm.so.2 without build-id.
                                               Module libxcb.so.1 without build-id.
                                               Module libX11.so.6 without build-id.
                                               Module libX11-xcb.so.1 without build-id.
                                               Module libxcb-randr.so.0 without build-id.
                                               Module libSDL2-2.0.so.0 without build-id.
                                               Module libopenvr_api.so without build-id.
                                               Module libsurvive.so.0 without build-id.
                                               Module libz.so.1 without build-id.
                                               Module libjpeg.so.62 without build-id.
                                               Module librealsense2.so.2.56 without build-id.
                                               Module libhidapi-libusb.so.0 without build-id.
                                               Module libbluetooth.so.3 without build-id.
                                               Module libopenhmd.so.0 without build-id.
                                               Module libusb-1.0.so.0 without build-id.
                                               Module libuvc.so.0 without build-id.
                                               Module libbsd.so.0 without build-id.
                                               Stack trace of thread 79383:
                                               #0  0x00007ff7272148ce _ZN6vortex13CVrController27CreateBooleanInputComponentEN2vr11EVRButtonIdEbRKSs (driver_lighthouse.so + 0x2148ce)
                                               #1  0x00007ff7272162a8 _ZN6vortex13CVrController21CreateInputComponentsEN2vr22ETrackedControllerRoleEPK20CTrackedDeviceConfig (driver_lighthouse.so + 0x2162a8)
                                               #2  0x00007ff727217cf0 _ZN6vortex13CVrControllerC2EPK20CTrackedDeviceConfigPNS_22IControllerStateDriverEmPN2vr14IVRDriverInputENS0_17EVrControllerTypeENS6_22ETrackedControllerRoleE (driver_lighthouse.so + 0x217cf0)
                                               #3  0x00007ff7270654c4 _ZN20CLighthouseHmdDriver21CreateControllerStateEPN6vortex33ICVrControllerHapticWrapperClientERK20CTrackedDeviceConfigPNS0_22IControllerStateDriverENS0_13CVrController17EVrControllerTypeEN2vr22ETrackedControllerRoleE (driver_lighthouse.so + 0x654c4)
                                               #4  0x00007ff72707ad31 _ZN20CLighthouseHmdDriver8ActivateEj (driver_lighthouse.so + 0x7ad31)
                                               #5  0x000055b71371c621 _ZN7Context9setup_hmdEPKcPN2vr26ITrackedDeviceServerDriverE (/nix/store/7fbd2payyl320bvmj9kf1w203gn3fpdk-monado-25.0.0/bin/monado-service + 0x449621)
                                               #6  0x00007ff72708a449 _ZN22CLighthouseHmdProvider17LookForNewDevicesEb (driver_lighthouse.so + 0x8a449)
                                               #7  0x00007ff72708a824 _ZN22CLighthouseHmdProvider4InitEPN2vr16IVRDriverContextE (driver_lighthouse.so + 0x8a824)
                                               #8  0x000055b71371d754 _ZN7Context6createERKNSt7__cxx1112basic_stringIcSt11char_traitsIcESaIcEEES7_St6vectorIPN2vr28IServerTrackedDeviceProviderESaISB_EE (/nix/store/7fbd2payyl320bvmj9kf1w203gn3fpdk-monado-25.0.0/bin/monado-service + 0x44a754)
                                               #9  0x000055b71371fa11 steamvr_lh_create_devices (/nix/store/7fbd2payyl320bvmj9kf1w203gn3fpdk-monado-25.0.0/bin/monado-service + 0x44ca11)
                                               #10 0x000055b7136c4032 steamvr_open_system (/nix/store/7fbd2payyl320bvmj9kf1w203gn3fpdk-monado-25.0.0/bin/monado-service + 0x3f1032)
                                               #11 0x000055b7136bfbcc p_create_system (/nix/store/7fbd2payyl320bvmj9kf1w203gn3fpdk-monado-25.0.0/bin/monado-service + 0x3ecbcc)
                                               #12 0x000055b71378cbd7 u_system_devices_create_from_prober (/nix/store/7fbd2payyl320bvmj9kf1w203gn3fpdk-monado-25.0.0/bin/monado-service + 0x4b9bd7)
                                               #13 0x000055b713322185 t_instance_create_system (/nix/store/7fbd2payyl320bvmj9kf1w203gn3fpdk-monado-25.0.0/bin/monado-service + 0x4f185)
                                               #14 0x000055b71331963d ipc_server_main (/nix/store/7fbd2payyl320bvmj9kf1w203gn3fpdk-monado-25.0.0/bin/monado-service + 0x4663d)
                                               #15 0x000055b713314050 main (/nix/store/7fbd2payyl320bvmj9kf1w203gn3fpdk-monado-25.0.0/bin/monado-service + 0x41050)
                                               #16 0x00007ff7ec42a4d8 __libc_start_call_main (libc.so.6 + 0x2a4d8)
                                               #17 0x00007ff7ec42a59b __libc_start_main@@GLIBC_2.34 (libc.so.6 + 0x2a59b)
                                               #18 0x000055b713315c65 _start (/nix/store/7fbd2payyl320bvmj9kf1w203gn3fpdk-monado-25.0.0/bin/monado-service + 0x42c65)
                                               
                                               Stack trace of thread 79391:
                                               #0  0x00007ff7ec51443d __poll (libc.so.6 + 0x11443d)
                                               #1  0x00007ff7ee190faf linux_udev_event_thread_main (libusb-1.0.so.0 + 0x14faf)
                                               #2  0x00007ff7ec49a97a start_thread (libc.so.6 + 0x9a97a)
                                               #3  0x00007ff7ec522d2c __clone3 (libc.so.6 + 0x122d2c)
                                               
                                               Stack trace of thread 79394:
                                               #0  0x00007ff7ec514125 __open (libc.so.6 + 0x114125)
                                               #1  0x00007ff72721e111 hid_open_path (driver_lighthouse.so + 0x21e111)
                                               #2  0x00007ff727144484 _ZN6vortex10CHidDevice4OpenEb (driver_lighthouse.so + 0x144484)
                                               #3  0x00007ff7271e1aa0 _ZN6vortex20CLighthouseUsbThread3RunEv (driver_lighthouse.so + 0x1e1aa0)
                                               #4  0x00007ff7271fddc2 _ZN6vortex13CThreadHelper14ThreadCallbackEPv (driver_lighthouse.so + 0x1fddc2)
                                               #5  0x00007ff7ec49a97a start_thread (libc.so.6 + 0x9a97a)
                                               #6  0x00007ff7ec522d2c __clone3 (libc.so.6 + 0x122d2c)
                                               ELF object binary architecture: AMD x86-64
Sep 06 09:09:33 darch systemd[2271]: monado.service: Main process exited, code=dumped, status=11/SEGV
Sep 06 09:09:33 darch systemd[2271]: monado.service: Failed with result 'core-dump'.
```
