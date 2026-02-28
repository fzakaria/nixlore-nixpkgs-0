From: "lucdew" <lucdew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: linux_6_18: KVM VMs with virtio-blk/virtiofs show excessive CPU usage and I/O latency regression vs 6.12
Date: Sat, 28 Feb 2026 13:19:19 +0000
Message-ID: <495198@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/495198
X-GitHub-Login: lucdew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On NixOS unstable with kernel 6.18.13, KVM virtual machines using virtio-blk and virtiofs consume significantly more CPU on the host compared to kernel 6.12.74. This causes severe I/O latency inside guests, manifesting as etcd/k3s fdatasync taking 1-5 seconds instead of the expected <100ms.

**Hardware**

Machine: LG Gram 16Z90R
CPU: Intel Core i7-1360P (Raptor Lake-P, 4P+8E cores)
NVMe: SK Hynix PC801 1TB (PCIe Gen4 x4)
Host filesystem: ext4 on LUKS (dm-crypt, aes-xts-plain64)

**NixOS/kernel versions**

Working: linux_6_12 (6.12.74)
Broken: linux_6_18 (6.18.13, current nixos-unstable)

**VM configuration**

Hypervisor: libvirt/QEMU-KVM
Disk: raw image, cache=writeback, discard=unmap, virtio-blk
Filesystem share: virtiofs (/home/user/data → /data1 in guest)
Guest RAM: 4-6GB, 4 vCPUs

**Symptoms on 6.18**
Host QEMU processes consuming 40-50% CPU each under normal k3s/etcd load:
root  48.1%  qemu-system-x86_64 (k3s-agent-0)
root  41.1%  qemu-system-x86_64 (k3s-agent-1)
root  36.6%  qemu-system-x86_64 (k3s-server)
etcd WAL fdatasync latency inside k3s-server VM:
{"msg":"slow fdatasync","took":"5.533056489s","expected-duration":"1s"}
{"msg":"slow fdatasync","took":"2.920957914s","expected-duration":"1s"}
{"msg":"slow fdatasync","took":"1.440366321s","expected-duration":"1s"}

dd fsync test inside VM (4K, iodepth=1, fdatasync):
kernel 6.18
4096000 bytes copied in 2.21 s, 1.9 MB/s

**# kernel 6.12 (same hardware, same config)**
significantly better
Host iostat showing dm-0 saturated with high w_await under 6.18 with normal workload.

I had to revert to Kernel 6.12 and the KVM VMs, the cpu consumption goes back to normal
boot.kernelPackages = pkgs.linuxPackages_6_12;

It is the only change that I did.

---
GitHub: https://github.com/NixOS/nixpkgs/issues/495198
